From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add documentation on using FIDO2 tokens in systemd stage1
Date: Sun, 08 Oct 2023 22:19:00 +0000
Message-ID: <259773.rc1349785919@nixpkgs.nixlore.dev>
In-Reply-To: <259773.rc1349745736@nixpkgs.nixlore.dev>
References: <259773@nixpkgs.nixlore.dev> <259773.rc1349745736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259773#discussion_r1349785919
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/luks-file-systems.section.md b/nixos/doc/manual/configuration/luks-file-systems.section.md
> @@ -75,3 +79,37 @@ as [Trezor](https://trezor.io/).
> [...]
> +tokens.
> +
> +```nix
> +boot.initrd = {
> +  luks.devices.root = {
> +    crypttabExtraOpts = [ "fido2-device=auto" ];
> +    device = "/dev/sda2";
> +  };

Yep, I use it on 2 devices now, none of them have this option anymore.
