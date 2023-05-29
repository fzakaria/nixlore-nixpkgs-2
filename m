From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gl2ps: drop mesa on darwin
Date: Mon, 29 May 2023 11:50:49 +0000
Message-ID: <234785.rc1209243016@nixpkgs.nixlore.dev>
In-Reply-To: <234785.rc1209242078@nixpkgs.nixlore.dev>
References: <234785@nixpkgs.nixlore.dev> <234785.rc1209242078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234785#discussion_r1209243016
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gl2ps/default.nix b/pkgs/development/libraries/gl2ps/default.nix
> @@ -23,9 +24,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      zlib
> +    libpng
> +  ] ++ lib.optionals stdenv.isLinux [

Done.
