From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Tue, 29 Jun 2021 23:15:16 +0000
Message-ID: <127003.rc661023817@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r661023817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxmp/default.nix b/pkgs/development/libraries/libxmp/default.nix
> @@ -16,7 +17,12 @@ stdenv.mkDerivation rec {
> [...]
>    src = fetchurl {
> +<<<<<<< HEAD
>      url = "mirror://sourceforge/xmp/libxmp/${name}.tar.gz";
>      sha256 = "sha256-eEfSYhEtFOhEL0TlrG7Z3bylTCUShHILVjyFKzHybnU=";
> +=======
> +    url = "mirror://sourceforge/xmp/libxmp/${pname}-${version}.tar.gz";
> +    sha256 = "1kycz4jsyvmf7ny9227b497wc7y5ligydi6fvvldmkf8hk63ad9m";
> +>>>>>>> b4f57a20082 (development: /s/name/pname&version/)

You messed up here.
