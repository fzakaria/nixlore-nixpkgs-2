From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Wayfire package.
Date: Sat, 05 Dec 2020 17:51:48 +0000
Message-ID: <105970.rc536831088@nixpkgs.nixlore.dev>
In-Reply-To: <105970.patch.4e4d806d1730@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev> <105970.patch.4e4d806d1730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970#discussion_r536831088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/shell.nix b/pkgs/applications/window-managers/wayfire/shell.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchFromGitHub
> +, meson, ninja, pkgconfig

```suggestion
, meson, ninja, pkg-config
```
