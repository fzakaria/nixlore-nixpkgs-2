From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Wayfire package.
Date: Sat, 05 Dec 2020 17:52:28 +0000
Message-ID: <105970.rc536831200@nixpkgs.nixlore.dev>
In-Reply-To: <105970.patch.4e4d806d1730@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev> <105970.patch.4e4d806d1730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970#discussion_r536831200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wcm.nix b/pkgs/applications/window-managers/wayfire/wcm.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, meson, ninja
> +, fetchFromGitHub, wayfire
> +, wf-shell, pkgconfig

```suggestion
, wf-shell, pkg-config
```
