From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uvesafb: init
Date: Sat, 22 Oct 2022 21:38:08 +0000
Message-ID: <197229.rc1002586421@nixpkgs.nixlore.dev>
In-Reply-To: <197229.patch.d31cf8ca0cbf@nixpkgs.nixlore.dev>
References: <197229@nixpkgs.nixlore.dev> <197229.patch.d31cf8ca0cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197229#discussion_r1002586421
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/uvesafb.nix b/nixos/modules/system/boot/uvesafb.nix
> @@ -0,0 +1,45 @@
> [...]
> +      };
> +    };
> +  };
> +  config = lib.mkIf cfg.enable {
> +
> +    boot.initrd = {
> +      kernelModules = [ "uvesafb" ];
> +

```suggestion
```
