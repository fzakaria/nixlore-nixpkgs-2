From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 11:22:24 +0000
Message-ID: <125180.rc643012937@nixpkgs.nixlore.dev>
In-Reply-To: <125180.patch.6bcd4fe4effb@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev> <125180.patch.6bcd4fe4effb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#discussion_r643012937
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
> @@ -6,6 +6,7 @@
>  , gnome-bluetooth
>  , gnome-desktop
>  , gnome-panel
> +, gnome-flashback # We need this knot-tying for mkSessionForWm.

This will be shadowed by the let binding won’t it?
