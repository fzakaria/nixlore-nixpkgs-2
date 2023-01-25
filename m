From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Wed, 25 Jan 2023 13:33:03 +0000
Message-ID: <210477.rc1086645629@nixpkgs.nixlore.dev>
In-Reply-To: <210477.rc1086625200@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.rc1086625200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1086645629
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/library/deepin-wayland-protocols/default.nix b/pkgs/desktops/deepin/library/deepin-wayland-protocols/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, extra-cmake-modules
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "deepin-wayland-protocols";
> +  version = "1.6.0-deepin.1.2";

dde-kwin/deepin-kwin/deepin-wayland-protocols/dwayland use snipe branch（for deepin v23)，This branch has just been synced to github, but the tag is not synced. so use commit like `chore: Update version number for 5.24.3-deepin.1.9` https://github.com/linuxdeepin/dwayland/commit/3e2d16d4278959c2aa76e1e1f4c0cff9f52a109f

upd:  now the tags of other projects have been synchronized except dde-kwin/deepin-kwin
