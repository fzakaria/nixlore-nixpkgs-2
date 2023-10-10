From: "dansbandit" <dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtspell: init at 1.0.1
Date: Tue, 10 Oct 2023 20:51:18 +0000
Message-ID: <258143.rc1353367592@nixpkgs.nixlore.dev>
In-Reply-To: <258143.rc1349819681@nixpkgs.nixlore.dev>
References: <258143@nixpkgs.nixlore.dev> <258143.rc1349819681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258143#discussion_r1353367592
X-GitHub-Login: dansbandit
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

It seems to be working, and 16 as well.
