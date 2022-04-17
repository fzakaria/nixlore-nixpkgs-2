From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Installer tests for systemd stage 1
Date: Sun, 17 Apr 2022 21:55:09 +0000
Message-ID: <169113.rc851808166@nixpkgs.nixlore.dev>
In-Reply-To: <169113.patch.9e8b463cce74@nixpkgs.nixlore.dev>
References: <169113@nixpkgs.nixlore.dev> <169113.patch.9e8b463cce74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169113#discussion_r851808166
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -504,6 +504,21 @@ in {
>            ''systemctl --no-block switch-root /sysroot "''${NEW_INIT}"''
>          ];
>        };
> +
> +      services.panic-on-fail = {

Throw this in a separate commit? First the test, then the fix for the test breaking?
