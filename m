From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Wed, 31 Aug 2022 10:13:24 +0000
Message-ID: <189091.rc959410265@nixpkgs.nixlore.dev>
In-Reply-To: <189091@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r959410265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-shell/default.nix b/pkgs/desktops/gnome/core/gnome-shell/default.nix
> @@ -155,6 +156,7 @@ stdenv.mkDerivation rec {
>      gnome-settings-daemon
>      gobject-introspection
>      mesa
> +    libgda

Rather than adding more dependencies to GNOME Shell, we patch the extensions: https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package-gnome-shell-ext
