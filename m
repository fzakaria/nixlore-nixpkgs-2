From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaru-remix-theme: init at 40
Date: Tue, 11 May 2021 11:38:16 +0000
Message-ID: <122566.rc630087162@nixpkgs.nixlore.dev>
In-Reply-To: <122566.patch.37c63402f29f@nixpkgs.nixlore.dev>
References: <122566@nixpkgs.nixlore.dev> <122566.patch.37c63402f29f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122566#discussion_r630087162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/yaru-remix/default.nix b/pkgs/data/themes/yaru-remix/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchFromGitHub, meson, sassc, pkg-config, glib, ninja,
> +  python3, gtk3, gnome3 }:

```suggestion
{ lib, stdenv, fetchFromGitHub, meson, sassc, pkg-config, glib, ninja, python3, gtk3, gnome3 }:
```
