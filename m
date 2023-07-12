From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: (cross) take llvmPackages from pkgsBuildTarget
Date: Wed, 12 Jul 2023 19:50:34 +0000
Message-ID: <227719.rc1261658948@nixpkgs.nixlore.dev>
In-Reply-To: <227719.rc1253519053@nixpkgs.nixlore.dev>
References: <227719@nixpkgs.nixlore.dev> <227719.rc1253519053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227719#discussion_r1261658948
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -15,10 +15,12 @@
>  , cupsSupport ? true
>  , pulseSupport ? config.pulseaudio or stdenv.isLinux
>  , commandLineArgs ? ""
> +, buildPackages

a817fac14215
