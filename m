From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unbreak xine-lib, xine-ui and dvdstyler
Date: Wed, 09 Feb 2022 20:13:43 +0000
Message-ID: <158703.rc803050706@nixpkgs.nixlore.dev>
In-Reply-To: <158703.rc802072189@nixpkgs.nixlore.dev>
References: <158703@nixpkgs.nixlore.dev> <158703.rc802072189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158703#discussion_r803050706
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xine-lib/default.nix b/pkgs/development/libraries/xine-lib/default.nix
> @@ -33,7 +35,21 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-71GyHRDdoQRfp9cRvZFxz9rwpaKHQjO88W/98o7AcAU=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

As I have seen here, sourceforge has no native way to [download patch files](https://sourceforge.net/p/forge/feature-requests/614/).

Just to make sure, and [to make hammer happy](https://github.com/jtojnar/nixpkgs-hammering), comment why these patches are needed, plus an advice to remove them at the next release.
