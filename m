From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Start to break up static overlay
Date: Sun, 20 Dec 2020 23:55:18 +0000
Message-ID: <107238.rc546455028@nixpkgs.nixlore.dev>
In-Reply-To: <107238.patch.f52263ced093@nixpkgs.nixlore.dev>
References: <107238@nixpkgs.nixlore.dev> <107238.patch.f52263ced093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107238#discussion_r546455028
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, appleDerivation, lib
> -, enableStatic ? stdenv.targetPlatform.isiOS
> -, enableShared ? !stdenv.targetPlatform.isiOS
> +, enableStatic ? stdenv.targetPlatform.isStatic

This should be hostPlatform
