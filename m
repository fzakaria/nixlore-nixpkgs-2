From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] xfce4-screensaver: init at 4.16.0
Date: Mon, 22 Nov 2021 14:11:55 +0000
Message-ID: <146665.rc754314877@nixpkgs.nixlore.dev>
In-Reply-To: <146665@nixpkgs.nixlore.dev>
References: <146665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146665#discussion_r754314877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix b/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  libXScrnSaver,
> +  libXrandr,
> +  libwnck3,
> +  libxfce4ui,
> +  libxklavier,
> +  pam,
> +  systemd,
> +  xfconf,

```suggestion
{ mkXfceDerivation,
, dbus-glib
, garcon
, glib
, gtk3
, libX11
, libXScrnSaver
, libXrandr
, libwnck3
, libxfce4ui
, libxklavier
, pam
, systemd
, xfconf
```
