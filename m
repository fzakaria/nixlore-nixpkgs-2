From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 16:16:53 +0000
Message-ID: <238777.rc1237265373@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237005579@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237005579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237265373
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,137 @@
> [...]
> +      description = lib.mdDoc ''
> +        hash configration of the kernel module esdm_es
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable (
> +    lib.mkMerge [

Can you explain a bit more. These lines build for me without throwing an error.
