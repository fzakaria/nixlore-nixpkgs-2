From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cypress.tests.example: init, jsonplaceholder: init
Date: Mon, 05 Jul 2021 21:15:12 +0000
Message-ID: <128799.rc664128647@nixpkgs.nixlore.dev>
In-Reply-To: <128799.rc661862794@nixpkgs.nixlore.dev>
References: <128799@nixpkgs.nixlore.dev> <128799.rc661862794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128799#discussion_r664128647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -1,4 +1,20 @@
> [...]
> +  mesa,
> +  nss,
> +  stdenv,
> +  udev,
> +  unzip,
> +  wrapGAppsHook,
> +  xorg,
> +}:

```suggestion
{ alsa-lib
, autoPatchelfHook
, callPackage
, fetchzip
, gnome2
, gtk2
, gtk3
, lib
, mesa
, nss
, stdenv
, udev
, unzip
, wrapGAppsHook
, xorg
}:
```
this produces the smallest possible diff and what should be used everywhere
