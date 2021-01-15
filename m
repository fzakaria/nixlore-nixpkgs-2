From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] darwin: check apple headers
Date: Fri, 15 Jan 2021 14:38:50 +0000
Message-ID: <109368.rc558348665@nixpkgs.nixlore.dev>
In-Reply-To: <109368.rc557457632@nixpkgs.nixlore.dev>
References: <109368@nixpkgs.nixlore.dev> <109368.rc557457632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109368#discussion_r558348665
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, appleDerivation, cpio, xnu, Libc, Libm, libdispatch, cctools, Libinfo
>  , dyld, Csu, architecture, libclosure, CarbonHeaders, ncurses, CommonCrypto
>  , copyfile, removefile, libresolv, Libnotify, libplatform, libpthread
> -, mDNSResponder, launchd, libutil, hfs, darling, darwin-stubs }:
> +, mDNSResponder, launchd, libutil, hfs, darling, darwin-stubs, ... }:

Sorry I don't quite get it, variadic attribute is widely used in nixpkgs, attributes which not stated here wouldn't even be evaluated, much less to cause rebuild.
