From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system/boot/systemd: add Ultrablue remote attestation in initrd
Date: Mon, 20 Mar 2023 11:06:09 +0000
Message-ID: <222068.rc1141955469@nixpkgs.nixlore.dev>
In-Reply-To: <222068.rc1141487068@nixpkgs.nixlore.dev>
References: <222068@nixpkgs.nixlore.dev> <222068.rc1141487068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222068#discussion_r1141955469
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-luks-ultrablue.nix b/nixos/tests/systemd-initrd-luks-ultrablue.nix
> @@ -0,0 +1,55 @@
> +import ./make-test-python.nix ({ lib, pkgs, ... }: let
> +
> +  keyfile = pkgs.writeText "luks-keyfile" ''

It's a LUKS Keyfile; as the variable name implies; and not a "Cert". What do you mean by this suggestion? I'm confused
