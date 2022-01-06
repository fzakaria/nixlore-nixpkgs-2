From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: init at 1.1.0
Date: Thu, 06 Jan 2022 11:02:12 +0000
Message-ID: <151136.rc779468567@nixpkgs.nixlore.dev>
In-Reply-To: <151136.rc777225801@nixpkgs.nixlore.dev>
References: <151136@nixpkgs.nixlore.dev> <151136.rc777225801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151136#discussion_r779468567
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/minigalaxy/default.nix b/pkgs/applications/misc/minigalaxy/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +, gobject-introspection
> +, gtk3
> +, python3
> +, python3Packages
> +, steam-run-native
> +, unzip
> +, webkitgtk
> +, wrapGAppsHook,}:

Please also remove the superfluous lines 15, 29-31.
