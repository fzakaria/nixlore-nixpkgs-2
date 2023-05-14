From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sun, 14 May 2023 12:55:25 +0000
Message-ID: <230380.rc1193142264@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1193136245@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1193136245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1193142264
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js.nix b/nixos/modules/services/home-automation/zwave-js.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +    mockDriver = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = mdDoc ''
> +        Use a mock USB serial driver (mutually exclusive with serialPort option).
> +      '';
> +    };

Maybe make it invisible, internal or whatever it is called.
