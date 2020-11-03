From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Tue, 03 Nov 2020 01:26:50 +0000
Message-ID: <101796.rc516382952@nixpkgs.nixlore.dev>
In-Reply-To: <101796.patch.1900b6e2d705@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.patch.1900b6e2d705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r516382952
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/tilp2.nix b/nixos/modules/programs/tilp2.nix
> @@ -0,0 +1,28 @@
> [...]
> +      description = ''
> +        Enable tilp2 and udev rules for supported calculators.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.udev.packages = [

How come it has to be a NixOS module?
