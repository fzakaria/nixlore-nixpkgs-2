From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] games: /s/name/pname&version/
Date: Tue, 22 Jun 2021 22:00:03 +0000
Message-ID: <127823.rc656611317@nixpkgs.nixlore.dev>
In-Reply-To: <127823.patch.ce3b463c7900@nixpkgs.nixlore.dev>
References: <127823@nixpkgs.nixlore.dev> <127823.patch.ce3b463c7900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127823#discussion_r656611317
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
> @@ -119,8 +119,9 @@ let
>  
>  in rec {
>    xonotic-data = fetchzip {
> -    name = "xonotic-data-${version}";
> -    url = "https://dl.xonotic.org/${name}.zip";
> +    name = "xonotic-data";
> +    version = version;

fetchzip doesn't take a version parameter (sorry for the 1-by-1 reviews, it's a big pr so I'm finding them mostly by building it)
