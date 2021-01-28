From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-i3-workspaces-plugin: init at 1.4.0
Date: Thu, 28 Jan 2021 08:05:21 +0000
Message-ID: <110995.rc565888708@nixpkgs.nixlore.dev>
In-Reply-To: <110995.patch.c1ee2f8d45ac@nixpkgs.nixlore.dev>
References: <110995@nixpkgs.nixlore.dev> <110995.patch.c1ee2f8d45ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110995#discussion_r565888708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin.nix
> @@ -0,0 +1,46 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, intltool, gtk3,
> +  libxfce4ui, libxfce4util, xfconf, xfce4-dev-tools, xfce4-panel,
> +  i3ipc-glib
> +}:

```suggestion
{ lib, stdenv, fetchFromGitHub, pkg-config, intltool, gtk3
, libxfce4ui, libxfce4util, xfconf, xfce4-dev-tools, xfce4-panel
, i3ipc-glib
}:
```
