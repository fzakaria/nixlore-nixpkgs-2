From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Fri, 07 Jul 2023 14:57:14 +0000
Message-ID: <241528.rc1255957367@nixpkgs.nixlore.dev>
In-Reply-To: <241528.rc1255940773@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.rc1255940773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1255957367
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,111 @@
> [...]
> +      default = false;
> +      example = true;
> +      description = lib.mdDoc ''
> +        Whether to hide direnv logging
> +      '';
> +    };
> +
> +    persistDerivations = lib.mkOption {

I suppose you mean defaulting to `true`.

https://github.com/NixOS/nixpkgs/blob/73d174c62ba412c79358895282b6ecee9497469a/nixos/lib/systemd-types.nix#L40
