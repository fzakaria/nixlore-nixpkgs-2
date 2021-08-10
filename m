From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeak: 4.10.2.2614 -> 5.3-19459
Date: Tue, 10 Aug 2021 23:56:33 +0000
Message-ID: <133310.rc686396789@nixpkgs.nixlore.dev>
In-Reply-To: <133310.rc686075788@nixpkgs.nixlore.dev>
References: <133310@nixpkgs.nixlore.dev> <133310.rc686075788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133310#discussion_r686396789
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
> @@ -1,33 +1,195 @@
> [...]
> +, autoconf, automake, autoreconfHook, bash, clang, dos2unix, file, gzip, perl
> +, pkg-config
> +, alsaLib, coreutils, freetype, glib, glibc, gnugrep, libpulseaudio, libtool
> +, libuuid, openssl, pango, xorg
> +, squeakImageVersion ? null, squeakImageHash ? null
> +, squeakSourcesHash ? null, squeakSourcesVersion ? null, squeakVersion ? null
> +, squeakVmVersion ? null, squeakVmVersionRelease ? null
> +, squeakVmCommitHash ? null, squeakVmCommitHashHash ? null

This is the sanest way I could think of to not make version overrides require copying & pasting this source into a new expression.
