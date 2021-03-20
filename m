From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Sat, 20 Mar 2021 17:31:10 +0000
Message-ID: <113122.rc598137994@nixpkgs.nixlore.dev>
In-Reply-To: <113122.patch.a5d373dee7be@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev> <113122.patch.a5d373dee7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r598137994
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -91,10 +108,13 @@ rec {
>      bintools = binutils;
>      libc = targetAndroidndkPkgs.libraries;
>      extraBuildCommands = ''
> +      echo "NIX_SUPPORT": $out/nix-support

This isn't needed, right?
