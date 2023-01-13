From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Fri, 13 Jan 2023 19:22:30 +0000
Message-ID: <209733.rc1069920424@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1068867117@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1068867117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1069920424
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qdmr.nix b/nixos/modules/programs/qdmr.nix
> @@ -0,0 +1,27 @@
> [...]
> +    };
> +  };
> +
> +  ###### implementation
> +  config = lib.mkIf config.programs.qdmr.enable {
> +    services.udev.packages = [ pkgs.qdmr ];
> +    environment.systemPackages = [ pkgs.qdmr ];
> +    #users.groups.dialout = {};

Ah you right i'm sorry ^^ fixed it
