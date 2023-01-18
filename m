From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Wed, 18 Jan 2023 07:25:12 +0000
Message-ID: <181787.rc1073172832@nixpkgs.nixlore.dev>
In-Reply-To: <181787.rc1027241609@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev> <181787.rc1027241609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#discussion_r1073172832
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/watchman/default.nix b/pkgs/development/tools/watchman/default.nix
> @@ -1,46 +1,86 @@
> -{ stdenv, lib, config, fetchFromGitHub, autoconf, automake, pcre
> -, libtool, pkg-config, openssl
> +{ stdenv, lib, config, fetchFromGitHub, pcre, cmake, folly, fizz, libsodium, fb303, cpptoml, rustPlatform, libunwind, double-conversion, lz4, zstd
> +, pkg-config, openssl, python3, gtest, glog, boost, libevent, fmt_9, zlib, wangle, fbthrift, edencommon, ensureNewerSourcesHook
>  , confFile ? config.watchman.confFile or null
>  , withApple ? stdenv.isDarwin, CoreServices

Fixed
