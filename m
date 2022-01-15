From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lightly-qt: init at 0.4.1
Date: Sat, 15 Jan 2022 17:49:49 +0000
Message-ID: <155063.rc785336756@nixpkgs.nixlore.dev>
In-Reply-To: <155063.patch.610b8b221042@nixpkgs.nixlore.dev>
References: <155063@nixpkgs.nixlore.dev> <155063.patch.610b8b221042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155063#discussion_r785336756
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/lightly-qt/default.nix b/pkgs/data/themes/lightly-qt/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  extra-cmake-modules,
> +  kdecoration,
> +  plasma-workspace,
> +  qtbase,
> +  qt5
> +}:

Styling:
```suggestion
{ mkDerivation
, lib
, fetchFromGitHub
, cmake
, extra-cmake-modules
, kdecoration
, plasma-workspace
, qtbase
, qt5
}:
```
