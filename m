From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Wed, 09 Nov 2022 12:30:42 +0000
Message-ID: <184833.rc1017875381@nixpkgs.nixlore.dev>
In-Reply-To: <184833.rc1017609603@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev> <184833.rc1017609603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#discussion_r1017875381
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/osk-sdl.nix b/nixos/modules/system/boot/osk-sdl.nix
> @@ -0,0 +1,92 @@
> [...]
> +    enable = mkEnableOption (lib.mdDoc "osk-sdl in initrd") // {
> +      description = lib.mdDoc ''
> +        Whether to enable the osk-sdl on-screen keyboard in initrd to unlock LUKS.
> +      '';
> +    };
> +  };
> +
> +  config = {

Done.
