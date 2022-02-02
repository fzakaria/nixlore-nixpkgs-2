From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-any-terminal: init at 0.2.15
Date: Wed, 02 Feb 2022 11:29:46 +0000
Message-ID: <157555.rc797512523@nixpkgs.nixlore.dev>
In-Reply-To: <157555.patch.4b259a5334b4@nixpkgs.nixlore.dev>
References: <157555@nixpkgs.nixlore.dev> <157555.patch.4b259a5334b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157555#discussion_r797512523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nautilus-open-any-terminal/default.nix b/pkgs/tools/misc/nautilus-open-any-terminal/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    dbus
> +    dconf
> +    gnome.nautilus
> +    gnome.nautilus-python
> +    gobject-introspection
> +    gsettings-desktop-schemas
> +    gtk3
> +    python3.pkgs.pygobject3

```suggestion
    python3Packages.pygobject3
```
