From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-papirus-folders: init at unstable-2023-02-03
Date: Thu, 23 Feb 2023 22:58:52 +0000
Message-ID: <214372.rc1116335060@nixpkgs.nixlore.dev>
In-Reply-To: <214372.patch.394f7208f076@nixpkgs.nixlore.dev>
References: <214372@nixpkgs.nixlore.dev> <214372.patch.394f7208f076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214372#discussion_r1116335060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-papirus-folders/default.nix b/pkgs/data/icons/catppuccin-papirus-folders/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  stdenvNoCC,
> +  lib,
> +  fetchFromGitHub,
> +  gtk3,
> +  papirus-icon-theme,
> +  flavor ? "mocha",
> +  accent ? "blue",
> +  ...

```suggestion
  accent ? "blue"
```
