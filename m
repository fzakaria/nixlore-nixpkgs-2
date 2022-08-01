From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vte, gnome-console: add darwin support
Date: Mon, 01 Aug 2022 12:50:39 +0000
Message-ID: <183352.rc934490986@nixpkgs.nixlore.dev>
In-Reply-To: <183352.rc934475733@nixpkgs.nixlore.dev>
References: <183352@nixpkgs.nixlore.dev> <183352.rc934475733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183352#discussion_r934490986
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/gnome-console/default.nix b/pkgs/applications/terminal-emulators/gnome-console/default.nix
> @@ -51,6 +52,11 @@ stdenv.mkDerivation rec {
>      wrapGAppsHook
>    ];
>  
> +  mesonFlags = lib.optionals (!stdenv.isLinux) [
> +    "-Dnautilus=disabled"

Fetched [upstream patch](https://gitlab.gnome.org/GNOME/console/-/commit/0e29a417d52e27da62f5cac461400be6a764dc65).
