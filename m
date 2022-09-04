From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scheme-bytestructures: add tests and make flags
Date: Sun, 04 Sep 2022 13:23:46 +0000
Message-ID: <189428.rc962313801@nixpkgs.nixlore.dev>
In-Reply-To: <189428.patch.cd06fdc327e0@nixpkgs.nixlore.dev>
References: <189428@nixpkgs.nixlore.dev> <189428.patch.cd06fdc327e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189428#discussion_r962313801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/scheme-modules/scheme-bytestructures/default.nix b/pkgs/development/scheme-modules/scheme-bytestructures/default.nix
> @@ -17,18 +17,16 @@ stdenv.mkDerivation rec {
> [...]
>      autoreconfHook pkg-config
>    ];
>    buildInputs = [
>      guile
>    ];
>  
> +  doCheck = true;
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];

I couldn't find why we want to set this or what this does.
