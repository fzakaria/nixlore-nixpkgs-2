From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Sat, 30 Jul 2022 02:03:31 +0000
Message-ID: <167388.rc933707417@nixpkgs.nixlore.dev>
In-Reply-To: <167388.rc933707117@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.rc933707117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r933707417
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/logiops/default.nix b/nixos/modules/hardware/logiops/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +            target = false;
> +          };
> +
> +          dpi = 1500;
> +
> +          buttons = [
> +            {
> +              cid = "0x53";

https://hyperrealm.github.io/libconfig/libconfig_manual.html#Integer-Values Hex is part of the spec.
