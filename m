From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: gobject-introspection from buildInputs to nativeBuildInputs
Date: Thu, 22 Jun 2023 12:38:41 +0000
Message-ID: <239191.rc1238469231@nixpkgs.nixlore.dev>
In-Reply-To: <239191@nixpkgs.nixlore.dev>
References: <239191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239191#discussion_r1238469231
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/tartan/default.nix b/pkgs/development/tools/analysis/tartan/default.nix
> @@ -26,10 +26,10 @@ stdenv.mkDerivation rec {
>      meson
>      ninja
>      pkg-config
> +    gobject-introspection
>    ];
>  
>    buildInputs = [
> -    gobject-introspection

This definitely uses g-i just to link libgirepository.
