From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Fri, 30 Jun 2023 12:27:26 +0000
Message-ID: <238777.rc1247806925@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237005579@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237005579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1247806925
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

I also think the aforementioned manual section supports keeping this line. Also these lines (63 and 64) are used in several other files (e.g. kbfs.nix https://github.com/NixOS/nixpkgs/blob/f723f2694e66769bb90286055584f455fbd9f959/nixos/modules/services/network-filesystems/kbfs.nix#L55C38-L55C38). If anyone else experiences the same error as @SuperSandro2000, i would like to hear about it though.
