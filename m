From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Thu, 16 Sep 2021 20:08:08 +0000
Message-ID: <136095.rc710439666@nixpkgs.nixlore.dev>
In-Reply-To: <136095.patch.edfd0b67c38b@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev> <136095.patch.edfd0b67c38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#discussion_r710439666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agg/default.nix b/pkgs/development/libraries/agg/default.nix
> @@ -9,7 +9,15 @@ stdenv.mkDerivation rec {
>      sha256 = "07wii4i824vy9qsvjsgqxppgqmfdxq0xa87i5yk53fijriadq7mb";
>    };
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ autoconf automake libtool freetype SDL libX11 ];
> +  buildInputs = [
> +    autoconf
> +    automake
> +    libtool

nativeBuildInputs
