From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Fri, 27 Jan 2023 15:47:00 +0000
Message-ID: <210477.rc1089114659@nixpkgs.nixlore.dev>
In-Reply-To: <210477.rc1088887436@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.rc1088887436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1089114659
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/library/gio-qt/default.nix b/pkgs/desktops/deepin/library/gio-qt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, cmake
> +, pkg-config
> +, wrapQtAppsHook
> +, glibmm
> +, doxygen
> +, buildDocs ? false

fix in  https://github.com/NixOS/nixpkgs/pull/212979
