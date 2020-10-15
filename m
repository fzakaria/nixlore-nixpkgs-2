From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Thu, 15 Oct 2020 21:24:54 +0000
Message-ID: <100120.rc505865972@nixpkgs.nixlore.dev>
In-Reply-To: <100120@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r505865972
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/gui.nix b/pkgs/os-specific/linux/cpupower/gui.nix
> @@ -0,0 +1,86 @@
> [...]
> +    gettext
> +    glib # needed for glib-compile-schemas
> +    gobject-introspection # need for gtk namespace to be available
> +    hicolor-icon-theme # needed for postinstall script
> +    meson
> +    ninja
> +    pkg-config
> +    python3

should be present in `buildPythonApplication`
```suggestion
```
