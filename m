From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atuin: init module
Date: Fri, 16 Dec 2022 03:02:04 +0000
Message-ID: <205712.rc1050327264@nixpkgs.nixlore.dev>
In-Reply-To: <205712.rc1047439282@nixpkgs.nixlore.dev>
References: <205712@nixpkgs.nixlore.dev> <205712.rc1047439282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205712#discussion_r1050327264
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -0,0 +1,87 @@
> [...]
> +      host = mkOption {
> +        type = types.str;
> +        default = "127.0.0.1";
> +        description = mdDoc "The host address the atuin server should listen on.";
> +      };
> +
> +      port = mkOption {
> +        type = types.ints.u16;

Done.
