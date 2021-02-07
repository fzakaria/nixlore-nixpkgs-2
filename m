From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhugetlbfs: 2.22 -> 2.23
Date: Sun, 07 Feb 2021 20:02:48 +0000
Message-ID: <112327.rc571684345@nixpkgs.nixlore.dev>
In-Reply-To: <112327.patch.08faefca1f82@nixpkgs.nixlore.dev>
References: <112327@nixpkgs.nixlore.dev> <112327.patch.08faefca1f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112327#discussion_r571684345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhugetlbfs/default.nix b/pkgs/development/libraries/libhugetlbfs/default.nix
> @@ -2,25 +2,15 @@
> [...]
>  
>    outputs = [ "bin" "dev" "man" "doc" "lib" "out" ];
>  
> -  patches = [
> -    # Don't check that 32-bit and 64-bit libraries don't get installed
> -    # to the same place if only one platform is being built for.
> -    # Can be removed if build succeeds without it.
> -    (fetchpatch {

Please remove fetchpatch from inputs.
