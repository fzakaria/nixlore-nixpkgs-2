From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgtpuzzles: 20220913 -> 20230403
Date: Mon, 03 Apr 2023 13:12:15 +0000
Message-ID: <222081.rc1155945148@nixpkgs.nixlore.dev>
In-Reply-To: <222081.patch.923d7fa14911@nixpkgs.nixlore.dev>
References: <222081@nixpkgs.nixlore.dev> <222081.patch.923d7fa14911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222081#discussion_r1155945148
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sgt-puzzles/default.nix b/pkgs/games/sgt-puzzles/default.nix
> @@ -6,11 +6,11 @@
> [...]
>    pname = "sgt-puzzles";
> -  version = "20220913.27dd36e";
> +  version = "20230403";
>  
> -  src = fetchurl {
> -    url = "http://www.chiark.greenend.org.uk/~sgtatham/puzzles/puzzles-${version}.tar.gz";
> -    hash = "sha256-fj1XWuXcW01uuC5dK2wDIrweyruSRdfEZBfmEj99zZE=";
> +  src = fetchGit {

Hash should be specified
