From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove various packages from nativeBuildInputs
Date: Sun, 17 Apr 2022 22:54:39 +0000
Message-ID: <166605.rc851812981@nixpkgs.nixlore.dev>
In-Reply-To: <166605.rc851681525@nixpkgs.nixlore.dev>
References: <166605@nixpkgs.nixlore.dev> <166605.rc851681525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166605#discussion_r851812981
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/brscan5/default.nix b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>      tar xfv data.tar.xz
>    '';
>  
> -  nativeBuildInputs = [ makeWrapper patchelf coreutils ];
> +  nativeBuildInputs = [ makeWrapper patchelf ];

Only on linux stdenv, not darwin.
