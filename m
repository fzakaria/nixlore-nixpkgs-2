From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] UHK-agent: Support for Ultimate Hacking Keyboard udev-rules and configuration application
Date: Mon, 15 Nov 2021 08:44:43 +0000
Message-ID: <132420.rc749106688@nixpkgs.nixlore.dev>
In-Reply-To: <132420.rc748662308@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev> <132420.rc748662308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420#discussion_r749106688
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/uhk-udev-rules/default.nix b/pkgs/os-specific/linux/uhk-udev-rules/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, uhk-agent }:
> +
> +stdenv.mkDerivation {
> +  pname = "uhk-udev-rules";
> +  version = lib.getVersion uhk-agent;

In my environment via `nix-build $PWD -A uhk-udev-rules; nix-build $PWD -A uhk-agent` this leads to the error `error: attribute 'version' missing`.
Can you hint on howto implement your suggestion?
