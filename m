From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra: 5-0-593-0 -> 5-0-609-0, geogebra6: 6-0-600-0 -> 6-0-609-0
Date: Fri, 23 Oct 2020 16:26:00 +0000
Message-ID: <101421.rc510999978@nixpkgs.nixlore.dev>
In-Reply-To: <101421.rc510989194@nixpkgs.nixlore.dev>
References: <101421@nixpkgs.nixlore.dev> <101421.rc510989194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101421#discussion_r510999978
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
> @@ -57,7 +29,59 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.geogebra.org/";
>      maintainers = with maintainers; [ ma27 ];
>      license = with licenses; [ gpl3 cc-by-nc-sa-30 geogebra ];
> -    platforms = platforms.all;
> +    platforms = with platforms; linux ++ darwin;

> You can check the validity of meta-sections by setting checkMeta = true; in your ~/.config/nixpkgs/config.nix btw :)

Thanks, didn't know about this option.
