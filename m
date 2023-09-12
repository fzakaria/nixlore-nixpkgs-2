From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use `llvmPackages_14` from `apple_sdk_11_0`
Date: Tue, 12 Sep 2023 07:04:09 +0000
Message-ID: <253892.c1715119388@nixpkgs.nixlore.dev>
In-Reply-To: <253892@nixpkgs.nixlore.dev>
References: <253892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253892#issuecomment-1715119388
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any plan to merge this to NixOS:23.05 as this is also failing in stable branch?

I believe the regression shouldn't be present on 23.05, as #252244 hasn't been backported. If you're referring to the build issues with Apple Silicon, the `x86_64-darwin` derivations on stable should work under Rosetta.
