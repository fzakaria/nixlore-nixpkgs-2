From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtspell: init at 1.0.1
Date: Mon, 09 Oct 2023 02:07:36 +0000
Message-ID: <258143.rc1349819681@nixpkgs.nixlore.dev>
In-Reply-To: <258143.patch.142346385c5b@nixpkgs.nixlore.dev>
References: <258143@nixpkgs.nixlore.dev> <258143.patch.142346385c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258143#discussion_r1349819681
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtspell/default.nix b/pkgs/development/libraries/qtspell/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, cmake
> +, enchant
> +, qttools
> +, pkg-config
> +, withDocs ? false
> +, doxygen
> +, glib
> +, llvmPackages_13

Can we use `llvmPackages` directly? （Currently 11 and planning to upgrade to 16 https://github.com/NixOS/nixpkgs/pull/241692
