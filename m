From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:53:57 +0000
Message-ID: <108366.rc607379749@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.ffcdd69c47a3@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.ffcdd69c47a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607379749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/system-settings/default.nix b/pkgs/desktops/lomiri/system-settings/default.nix
> @@ -0,0 +1,45 @@
> +{ mkDerivation, lib, fetchFromGitHub, fetchpatch, cmake, pkg-config, intltool, qtbase, qtdeclarative, upower, accountsservice_0642, geonames, click, gsettings-qt, gtk3, gnome3, trust-store, libqtdbusmock, libqtdbustest, xvfb_run, polkit
> +}:

```suggestion
{ mkDerivation, lib, fetchFromGitHub, fetchpatch, cmake, pkg-config, intltool, qtbase, qtdeclarative
, upower, accountsservice_0642, geonames, click, gsettings-qt, gtk3, gnome3, trust-store, libqtdbusmock
, libqtdbustest, xvfb_run, polkit }:
```
