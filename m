From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: fix cross-compilation
Date: Tue, 27 Jul 2021 09:10:56 +0000
Message-ID: <131653.rc677266617@nixpkgs.nixlore.dev>
In-Reply-To: <131653.patch.6042dd28cfba@nixpkgs.nixlore.dev>
References: <131653@nixpkgs.nixlore.dev> <131653.patch.6042dd28cfba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131653#discussion_r677266617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpg-error/fix-1.42-cross-compilation.patch b/pkgs/development/libraries/libgpg-error/fix-1.42-cross-compilation.patch
> @@ -0,0 +1,142 @@
> +diff --git a/src/gen-lock-obj.sh b/src/gen-lock-obj.sh

Why is this patch so long for a one line diff?
