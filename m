From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Systemd stage 1 testing backdoor
Date: Wed, 20 Sep 2023 08:36:41 +0000
Message-ID: <256226.rc1331248754@nixpkgs.nixlore.dev>
In-Reply-To: <256226.rc1330992207@nixpkgs.nixlore.dev>
References: <256226@nixpkgs.nixlore.dev> <256226.rc1330992207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256226#discussion_r1331248754
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-simple.nix b/nixos/tests/systemd-initrd-simple.nix
> @@ -2,16 +2,19 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
>    name = "systemd-initrd-simple";
>  
>    nodes.machine = { pkgs, ... }: {
> -    boot.initrd.systemd = {
> -      enable = true;
> -      emergencyAccess = true;

@flokli We didn't use it. I think it was just something for testing purposes that made it into the initial sd-initrd PR back in 2022 by mistake, and it's been bothering me ever since :P
