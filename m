From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-guest: remove security.rngd setting
Date: Wed, 06 Jan 2021 18:29:43 +0000
Message-ID: <108544.rc552889632@nixpkgs.nixlore.dev>
In-Reply-To: <108544.rc552782253@nixpkgs.nixlore.dev>
References: <108544@nixpkgs.nixlore.dev> <108544.rc552782253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108544#discussion_r552889632
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/qemu-guest.nix b/nixos/modules/profiles/qemu-guest.nix
> @@ -15,5 +15,5 @@
>        hwclock -s
>      '';
>  
> -  security.rngd.enable = lib.mkDefault false;

Sorry, that's what I had intended, instead I accidentally just reverted c27360ae47a76fe8de6a23a21e19e3d85e13dc0c.
Fixed.
