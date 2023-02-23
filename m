From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Thu, 23 Feb 2023 00:55:12 +0000
Message-ID: <217402.rc1115147644@nixpkgs.nixlore.dev>
In-Reply-To: <217402.patch.3d173e9635eb@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.patch.3d173e9635eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1115147644
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xborders/default.nix b/pkgs/tools/X11/xborders/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  python3Packages,
> +  fetchFromGitHub,
> +  libwnck,
> +  gtk3,
> +  libnotify,
> +  wrapGAppsHook,
> +  gobject-introspection
> +}:

Are you using [Alejandra](https://github.com/kamadorueda/alejandra)? 
According to https://github.com/NixOS/rfcs/pull/101, the blessed code formatter will be [nixpkgs-fmt](https://github.com/nix-community/nixpkgs-fmt). 

```suggestion
{ lib
  , buildPythonPackage
  , python3Packages
  , fetchFromGitHub
  , libwnck
  , gtk3
  , libnotify
  , wrapGappsHook
  , gobject-introspection
}:
```
