From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Thu, 15 Oct 2020 21:26:25 +0000
Message-ID: <100120.rc505867292@nixpkgs.nixlore.dev>
In-Reply-To: <100120@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r505867292
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/gui.nix b/pkgs/os-specific/linux/cpupower/gui.nix
> @@ -0,0 +1,86 @@
> [...]
> +, hicolor-icon-theme
> +, libappindicator
> +, meson
> +, ninja
> +, pkg-config
> +, python3
> +, systemd
> +, wrapGAppsHook

```suggestion
, wrapGAppsHook

# python packages
, libappindicator
, dbus-python
, pygobject3
, pyxdg
```
