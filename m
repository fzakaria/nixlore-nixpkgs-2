From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Thu, 23 Dec 2021 20:06:22 +0000
Message-ID: <148550.rc774760365@nixpkgs.nixlore.dev>
In-Reply-To: <148550.rc767231479@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev> <148550.rc767231479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#discussion_r774760365
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,142 +1,130 @@
> [...]
> -  version = "2.93.5";
> +  version = "3.0.0";
>  
> +  # We use fetchurl here instead of fetchzip,
> +  # so that source is available at the https://tarballs.nixos.org
>    src = fetchurl {
>      url = "https://download.blender.org/source/${pname}-${version}.tar.xz";
>      sha256 = "1fsw8w80h8k5w4zmy659bjlzqyn5i198hi1kbpzfrdn8psxg2bfj";

Sorry, my fault, i've messed up when rebasing, ugh :1st_place_medal:
