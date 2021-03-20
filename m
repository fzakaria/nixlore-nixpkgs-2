From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Sat, 20 Mar 2021 18:43:25 +0000
Message-ID: <113122.rc598145485@nixpkgs.nixlore.dev>
In-Reply-To: <113122.rc598137994@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev> <113122.rc598137994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r598145485
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -91,10 +108,13 @@ rec {
>      bintools = binutils;
>      libc = targetAndroidndkPkgs.libraries;
>      extraBuildCommands = ''
> +      echo "NIX_SUPPORT": $out/nix-support

yeah. sorry. debug.
