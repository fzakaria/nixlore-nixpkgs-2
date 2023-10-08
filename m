From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 2.2 -> 2.3
Date: Sun, 08 Oct 2023 14:43:10 +0000
Message-ID: <259727.rc1349707953@nixpkgs.nixlore.dev>
In-Reply-To: <259727.patch.69308fb32f6f@nixpkgs.nixlore.dev>
References: <259727@nixpkgs.nixlore.dev> <259727.patch.69308fb32f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259727#discussion_r1349707953
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
> @@ -23,9 +23,15 @@ stdenv.mkDerivation rec {
> [...]
>      rev = version;
> -    sha256 = "sha256-QrRe/DcjpTMejHXDSOLbjpJywod8qIjP6/leTZ21rhE=";
> +    sha256 = "sha256-cEfknRVtOJykEO9Iqlb0UoiayYtu+ugvmmZqAD5cGnE=";
>    };
>  
> +  patches = [
> +    # Submitted upstream at
> +    # https://gitlab.freedesktop.org/xdg/shared-mime-info/-/issues/211.

Maybe remove the period here, GitHub considers it a part of the link :crying_cat_face:
