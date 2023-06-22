From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] cups: 2.4.2 -> 2.4.5
Date: Thu, 22 Jun 2023 06:25:06 +0000
Message-ID: <238068.rc1238052411@nixpkgs.nixlore.dev>
In-Reply-To: <238068.patch.48c670a036db@nixpkgs.nixlore.dev>
References: <238068@nixpkgs.nixlore.dev> <238068.patch.48c670a036db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238068#discussion_r1238052411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -24,24 +24,15 @@
> [...]
> -    sha256 = "sha256-8DzLQLCH0eMJQKQOAUHcu6Jj85l0wg658lIQZsnGyQg=";
> +    sha256 = "sha256-mkBN5V90UlsKaFHfDP3r+hIVrsDnwve+a5sJtpFvsAA=";
>    };
>  
>    outputs = [ "out" "lib" "dev" "man" ];
>  
> -  patches = [
> -    (fetchpatch {

It was forgotten in the original commit to drop fetchpatch from inputs
