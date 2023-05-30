From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-corelibs: set NIX_COREFOUNDATION_RPATH in a hook
Date: Tue, 30 May 2023 17:26:53 +0000
Message-ID: <234861.c1568804430@nixpkgs.nixlore.dev>
In-Reply-To: <234861@nixpkgs.nixlore.dev>
References: <234861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234861#issuecomment-1568804430
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Closes #230870
> 
> I don't see how this can fix darwin-to-linux cross.

The other part is in the stdenv rework that drops setting `NIX_COREFOUNDATION_RPATH` from the `preHook`. I can do that here even though it’ll just be replaced by the rework, so this PR is self-contained and complete.
