From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.8.6 -> 2.8.9
Date: Sun, 20 Aug 2023 07:15:47 +0000
Message-ID: <250223.rc1299318748@nixpkgs.nixlore.dev>
In-Reply-To: <250223.patch.32cd6f0e3046@nixpkgs.nixlore.dev>
References: <250223@nixpkgs.nixlore.dev> <250223.patch.32cd6f0e3046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250223#discussion_r1299318748
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
> @@ -1,33 +1,16 @@
>  { lib, stdenv, fetchFromGitHub, fetchpatch, kernel }:

Maybe remove fetchpatch?
