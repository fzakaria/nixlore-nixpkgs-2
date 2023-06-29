From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 29 Jun 2023 09:47:36 +0000
Message-ID: <238777.rc1246400345@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237005579@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237005579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1246400345
X-GitHub-Login: SuperSandro2000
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

I am not sure under which exact conditions but it would be good to avoid this.
