From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seafile-client: 8.0.7 -> 9.0.2
Date: Mon, 29 May 2023 06:35:10 +0000
Message-ID: <223575.rc1208968467@nixpkgs.nixlore.dev>
In-Reply-To: <223575.patch.605514885462@nixpkgs.nixlore.dev>
References: <223575@nixpkgs.nixlore.dev> <223575.patch.605514885462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223575#discussion_r1208968467
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsearpc/default.nix b/pkgs/development/libraries/libsearpc/default.nix
> @@ -9,14 +9,14 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  version = "3.2.0";
> +  version = "3.3";

Just in case, please move python3 from buildInputs to nativeBuildInputs, otherwise cross-compilation is broken.
