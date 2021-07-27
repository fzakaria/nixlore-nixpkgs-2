From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: fix cross-compilation
Date: Tue, 27 Jul 2021 09:50:08 +0000
Message-ID: <131653.rc677295761@nixpkgs.nixlore.dev>
In-Reply-To: <131653.rc677266617@nixpkgs.nixlore.dev>
References: <131653@nixpkgs.nixlore.dev> <131653.rc677266617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131653#discussion_r677295761
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpg-error/fix-1.42-cross-compilation.patch b/pkgs/development/libraries/libgpg-error/fix-1.42-cross-compilation.patch
> @@ -0,0 +1,142 @@
> +diff --git a/src/gen-lock-obj.sh b/src/gen-lock-obj.sh

It's the exact patch file I linked, off their phabricator. Decided not to minimise it, as if the base code changes in future, it will incorporate the fix, so the patch should be deleted anyway.
