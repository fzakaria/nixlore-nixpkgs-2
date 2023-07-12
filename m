From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dialog: 1.3-20220728 -> 1.3-20230209
Date: Wed, 12 Jul 2023 10:18:28 +0000
Message-ID: <242580.rc1260954959@nixpkgs.nixlore.dev>
In-Reply-To: <242580.rc1260864637@nixpkgs.nixlore.dev>
References: <242580@nixpkgs.nixlore.dev> <242580.rc1260864637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242580#discussion_r1260954959
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dialog/default.nix b/pkgs/tools/misc/dialog/default.nix
> @@ -3,27 +3,30 @@
> [...]
>    pname = "dialog";
> -  version = "1.3-20220728";
> +  version = "1.3-20230209";
>  
>    src = fetchurl {
> -    url = "ftp://ftp.invisible-island.net/dialog/dialog-${finalAttrs.version}.tgz";
> -    hash = "sha256-VEGJc9VZpGGwBpX6/mjfYvK8c9UGtDaCHXfKPfRUGQs=";
> +    url = "https://invisible-island.net/archives/dialog/dialog-${finalAttrs.version}.tgz";

I use `finalAttrs` because I don't like `rec` (https://nix.dev/recipes/best-practices#recursive-attribute-set-rec).
