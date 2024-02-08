From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Thu, 08 Feb 2024 02:09:55 +0000
Message-ID: <244907.rc1482328146@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1271456064@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1271456064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1482328146
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/defaults.nix b/nixos/modules/system/boot/loader/defaults.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +    timeout = mkOption {
> +      default = 5;
> +      type = types.nullOr types.int;
> +      description = lib.mdDoc ''
> +        Timeout (in seconds) until loader boots the default menu item. Use null if the loader menu should be displayed indefinitely.
> +
> +        Not all bootloaders supports timeouts.

Let me know when you find the syntax in the meantime, will resolve until then.
