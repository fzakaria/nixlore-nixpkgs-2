From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uvesafb: init
Date: Sat, 22 Oct 2022 16:48:49 +0000
Message-ID: <197229.rc1002533382@nixpkgs.nixlore.dev>
In-Reply-To: <197229.patch.d31cf8ca0cbf@nixpkgs.nixlore.dev>
References: <197229@nixpkgs.nixlore.dev> <197229.patch.d31cf8ca0cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197229#discussion_r1002533382
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/uvesafb.nix b/nixos/modules/system/boot/uvesafb.nix
> @@ -0,0 +1,45 @@
> [...]
> +      enable = lib.mkEnableOption (lib.mdDoc "uvesafb");
> +
> +      gfx-mode = lib.mkOption {
> +        type = lib.types.str;
> +
> +        default = "1024x768-32";
> +
> +        description = lib.mdDoc "Screen resolution";

Please add a few examples.
