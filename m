From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGit{Hub,Lab}: add meta.changelog
Date: Wed, 03 Nov 2021 15:02:20 +0000
Message-ID: <144141.rc742033328@nixpkgs.nixlore.dev>
In-Reply-To: <144141.patch.b5bc1faf2e05@nixpkgs.nixlore.dev>
References: <144141@nixpkgs.nixlore.dev> <144141.patch.b5bc1faf2e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144141#discussion_r742033328
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libglvnd/default.nix b/pkgs/development/libraries/libglvnd/default.nix
> @@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
>        dispatch each API call to at runtime.
>        Both GLX and EGL are supported, in any combination with OpenGL and OpenGL ES.
>      '';
> -    inherit (src.meta) homepage;
> +    inherit (src.meta) homepage changelog;

https://gitlab.freedesktop.org/glvnd/libglvnd/-/releases/v1.3.4/

HTTP 404.
