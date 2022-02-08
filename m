From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unbreak xine-lib, xine-ui and dvdstyler
Date: Tue, 08 Feb 2022 21:26:36 +0000
Message-ID: <158703.rc802072189@nixpkgs.nixlore.dev>
In-Reply-To: <158703.patch.1b37c0b43737@nixpkgs.nixlore.dev>
References: <158703@nixpkgs.nixlore.dev> <158703.patch.1b37c0b43737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158703#discussion_r802072189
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

Will these patches be incorporated in the future?
