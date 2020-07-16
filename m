From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gtk: add gnome-settings-daemon
Date: Thu, 16 Jul 2020 22:10:58 +0000
Message-ID: <93307.rc456107298@nixpkgs.nixlore.dev>
In-Reply-To: <93307.patch.749418c6b4c0@nixpkgs.nixlore.dev>
References: <93307@nixpkgs.nixlore.dev> <93307.patch.749418c6b4c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93307#discussion_r456107298
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix b/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix
> @@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
>      gsettings-desktop-schemas
>      gtk3
>      gnome3.gnome-desktop
> +    gnome3.gnome-settings-daemon

Could you add a comment that it is for schemas for settings API?
