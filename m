From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Fri, 30 Jun 2023 12:06:26 +0000
Message-ID: <228288.rc1247789625@nixpkgs.nixlore.dev>
In-Reply-To: <228288.rc1205921231@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.rc1205921231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1247789625
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bcg.nix b/nixos/modules/services/misc/bcg.nix
> @@ -0,0 +1,176 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [
> +      pkgs.python3Packages.bcg
> +      pkgs.python3Packages.bch

They provide control utilities such as listing connected devices or pairing new ones. It makes sense to me to provide them to the user as well.
