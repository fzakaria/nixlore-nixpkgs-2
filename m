From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: (cross) take llvmPackages from pkgsBuildTarget
Date: Wed, 05 Jul 2023 19:07:32 +0000
Message-ID: <227719.rc1253519053@nixpkgs.nixlore.dev>
In-Reply-To: <227719.patch.5f31f72256c7@nixpkgs.nixlore.dev>
References: <227719@nixpkgs.nixlore.dev> <227719.patch.5f31f72256c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227719#discussion_r1253519053
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -15,10 +15,12 @@
>  , cupsSupport ? true
>  , pulseSupport ? config.pulseaudio or stdenv.isLinux
>  , commandLineArgs ? ""
> +, buildPackages

buildPackages is added but unused
