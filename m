From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isabelle-2022 -> isabelle-2023
Date: Sun, 17 Sep 2023 18:49:57 +0000
Message-ID: <255257.rc1328130231@nixpkgs.nixlore.dev>
In-Reply-To: <255257.rc1327479981@nixpkgs.nixlore.dev>
References: <255257@nixpkgs.nixlore.dev> <255257.rc1327479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255257#discussion_r1328130231
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -56,18 +56,18 @@ in stdenv.mkDerivation (finalAttrs: rec {
> [...]
> -        sha256 = "1ih4gykkp1an43qdgc5xzyvf30fhs0dah3y0a5ksbmvmjsfnxyp7";
> +        sha256 = "sha256-Go4ZCsDz5gJ7uWG5VLrNJOddMPX18G99FAadpX53Rqg=";
>        }
>      else
>        fetchurl {
>          url = "https://isabelle.in.tum.de/website-${dirname}/dist/${dirname}_linux_arm.tar.gz";
> -        hash = "sha256-qI/BR/KZwLjnkO5q/yYeW4lN4xyUe78VOM2INC/Z/io=";
> +        hash = "09s4cwygz465pmyqlf799a0mbbmlzhqj75xnk7raphqa92rp2g2g";

It should be generated in SRI format.
How did you build this?
Have you read the OfBorg error messages?
