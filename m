From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shticker-book-unwritten: init at 1.0.3
Date: Mon, 08 Mar 2021 18:25:40 +0000
Message-ID: <115422.rc589649292@nixpkgs.nixlore.dev>
In-Reply-To: <115422@nixpkgs.nixlore.dev>
References: <115422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115422#discussion_r589649292
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shticker_book_unwritten/default.nix b/pkgs/games/shticker_book_unwritten/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, openssl, pkg-config, steam-run-native, lib }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "shticker_book_unwritten";

If the name is adjusted in `pkgs/top-level/all-packages.nix`, then it should also be adjusted here, and the package path itself should be changed, too (I suppose, I'm not completely sure...).
