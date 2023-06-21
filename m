From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 16:16:47 +0000
Message-ID: <238777.rc1237265236@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237004831@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237004831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237265236
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,137 @@
> [...]
> +        enable ESDM kernel module
> +      '';
> +    };
> +    serverEnable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;
> +      description = lib.mdDoc ''
> +        enable option for ESDM server service

I have changed the description a bit in commit: (https://github.com/NixOS/nixpkgs/pull/238777/commits/8be5b2fe775d868b1c853f97d5f2e744cd219380)
But maybe i will change them again, if they are not verbose enough.
