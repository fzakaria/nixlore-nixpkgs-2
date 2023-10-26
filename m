From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Thu, 26 Oct 2023 19:50:41 +0000
Message-ID: <260241.rc1373743184@nixpkgs.nixlore.dev>
In-Reply-To: <260241.rc1373705328@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.rc1373705328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1373743184
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
> @@ -14,6 +14,11 @@ let
>      boot.loader.efi.canTouchEfiVariables = true;
>      environment.systemPackages = [ pkgs.efibootmgr ];
>    };
> +
> +  common_xbootldr = recursiveUpdate common {

Updated.
