From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Thu, 13 Apr 2023 15:59:51 +0000
Message-ID: <201027.rc1165742900@nixpkgs.nixlore.dev>
In-Reply-To: <201027.rc1022926209@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.rc1022926209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1165742900
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
> @@ -0,0 +1,90 @@
> +{ lib
> +, stdenv
> +, flutter
> +, supportsLinuxDesktop ? stdenv.isLinux

We don't even supply Dart sources for macOS. Perhaps we can indicate that Flutter in its entirety is Linux-only in a meta attribute?
