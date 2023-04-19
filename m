From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Wed, 19 Apr 2023 22:38:03 +0000
Message-ID: <223282.c1515470680@nixpkgs.nixlore.dev>
In-Reply-To: <223282@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1515470680
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius thanks for the heads-up (and sorry for the delay - I was sick). I can built `chromiumBeta` (M113) with `llvmPackages_16` from this PR and the VM test passes (which is quite a relief smile) so functionally it LGTM. Would be great if we could get this merged soon. Are there any blockers left?

The idea was to have some common "helper" function to be involved once we finished ensuring that llvmPackages_15 and llvmPackages_git have almost zero delta in patches, etc.

cc @rrbutani @alyssais 

I think we are almost there for the delta in patches. llvmPackages_git was bumped to llvmPackages_15.
Once we confirm that delta is zero, we can introduce the helper I guess, to reduce code duplication and onboard llvmPackages_16 as part of this helper with updated patches.
