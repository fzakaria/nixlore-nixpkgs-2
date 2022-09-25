From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-icon-theme: 2022-02-28 -> 2022-09-20
Date: Sun, 25 Sep 2022 21:03:51 +0000
Message-ID: <192006.rc979461009@nixpkgs.nixlore.dev>
In-Reply-To: <192006.patch.f1b8468556ee@nixpkgs.nixlore.dev>
References: <192006@nixpkgs.nixlore.dev> <192006.patch.f1b8468556ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192006#discussion_r979461009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/fluent-icon-theme/default.nix b/pkgs/data/icons/fluent-icon-theme/default.nix
> @@ -1,73 +1,60 @@
> [...]
> +  fetchFromGitHub,
> +  gtk3,
> +  hicolor-icon-theme,
> +  jdupes,
> +  roundedIcons ? false,
> +  blackPanelIcons ? false,
> +  colorVariants ? [],
> +}: let

```suggestion
{ lib
, stdenvNoCC
, fetchFromGitHub
, gtk3
, hicolor-icon-theme
, jdupes
, roundedIcons ? false
, blackPanelIcons ? false
, colorVariants ? []
}:

let
```
nixpkgs is not using alejandra and it is incompatible with nixpkgs-fmt and nix-fmt.
