From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-fonts: add font selection parameter
Date: Thu, 17 Nov 2022 23:30:58 +0000
Message-ID: <201556.rc1025838299@nixpkgs.nixlore.dev>
In-Reply-To: <201556.rc1024530366@nixpkgs.nixlore.dev>
References: <201556@nixpkgs.nixlore.dev> <201556.rc1024530366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201556#discussion_r1025838299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -20,8 +27,9 @@ stdenvNoCC.mkDerivation {
> [...]
>      rm -rv ofl/cabincondensed \
> -           ofl/signikanegative \
> -           ofl/signikanegativesc
> +      ofl/signikanegative \
> +      ofl/signikanegativesc \
> +      axisregistry/tests/data
>  
>      if find . -name "*.ttf" | sed 's|.*/||' | sort | uniq -c | sort -n | grep -v '^.*1 '; then

Oh, yeah
