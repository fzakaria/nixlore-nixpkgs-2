From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 14:44:59 +0000
Message-ID: <164943.rc831189540@nixpkgs.nixlore.dev>
In-Reply-To: <164943.r915844324@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.r915844324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r831189540
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd.nix b/nixos/tests/systemd-initrd.nix
> @@ -0,0 +1,24 @@
> +import ./make-test-python.nix ({ lib, pkgs, ... }: {

Maybe call the entire test `systemd-initrd-simple` or something like this so it's more consistent when adding more tests in the future
