From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 28 Feb 2022 12:00:29 +0000
Message-ID: <161788.rc815826858@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.67b5b4cabfee@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.67b5b4cabfee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r815826858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  # Override GNOME defaults to disable GNOME tour
> +  services.xserver.desktopManager.gnome.extraGSettingsOverrides = ''
> +  [org.gnome.shell]
> +  welcome-dialog-last-shown-version='9999999999'
> +  '';
> +

```suggestion
    [org.gnome.shell]
    welcome-dialog-last-shown-version='9999999999'
  '';
```
