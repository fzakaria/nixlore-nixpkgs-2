From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 14 Aug 2021 11:58:29 +0000
Message-ID: <131928.c898885030@nixpkgs.nixlore.dev>
In-Reply-To: <131928@nixpkgs.nixlore.dev>
References: <131928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131928#issuecomment-898885030
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haskell failures are related to this [GHC-Issue with libffi 3.4](https://gitlab.haskell.org/ghc/ghc/-/issues/20051). Seems like we'll have to either backport their [MR fixing this](https://gitlab.haskell.org/ghc/ghc/-/merge_requests/6155) ourselves or switch to the libffi bundled with GHC (which I'd like to avoid).
> 
> Edit: The linked issue mentions that `--disable-exec-static-tramp` may work as a workaround.

Thanks for looking into this @sternenseemann. 
Given that the MR has been accepted and will make its way into the next GHC release I'd be in favor of already picking it into our GHC builds.
Can you open a PR (against this branch) to add that patch?

EDIT: Given that the patch is huge maybe that flag is the better option.
