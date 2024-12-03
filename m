From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtspell: init at 1.0.1
Date: Tue, 03 Dec 2024 12:43:19 +0000
Message-ID: <258143.rc1867659991@nixpkgs.nixlore.dev>
In-Reply-To: <258143.patch.142346385c5b@nixpkgs.nixlore.dev>
References: <258143@nixpkgs.nixlore.dev> <258143.patch.142346385c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258143#discussion_r1867659991
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtspell/default.nix b/pkgs/development/libraries/qtspell/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  doxygen,
> +  enchant,
> +  glib,
> +  kdePackages,

```suggestion
  qtbase,
  qttool,
```
Packages defined in qt6-packages.nix should not use kdePackages/qt6Packages, just use qttools which is the qt 6 version
