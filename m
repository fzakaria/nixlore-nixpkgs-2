From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portals: point $XDG_DESKTOP_PORTAL_DIR at the current system
Date: Mon, 15 Aug 2022 23:16:55 +0000
Message-ID: <186857.rc946212207@nixpkgs.nixlore.dev>
In-Reply-To: <186857.rc946203321@nixpkgs.nixlore.dev>
References: <186857@nixpkgs.nixlore.dev> <186857.rc946203321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186857#discussion_r946212207
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -163,6 +163,7 @@ in
>          "/share/kxmlgui5"
>          "/share/systemd"
>          "/share/thumbnailers"
> +        "/share/xdg-desktop-portal"

Good point, the module actually already modifies that variable and I'm just blind.
