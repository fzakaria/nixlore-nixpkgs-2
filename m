From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Tue, 30 Nov 2021 19:13:51 +0000
Message-ID: <146795.rc759584891@nixpkgs.nixlore.dev>
In-Reply-To: <146795.patch.e16074e889c8@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev> <146795.patch.e16074e889c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#discussion_r759584891
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
> @@ -0,0 +1,28 @@
> [...]
> +        };
> +      };
> +
> +      # Unfortunately, it appears these paths are hard-coded in
> +      tmpfiles.rules = [
> +        "L+ /usr/bin/route - - - - ${pkgs.nettools}/bin/route"
> +        "L+ /usr/bin/ifconfig - - - - ${pkgs.nettools}/bin/ifconfig"
> +      ];

Maybe this software belongs in [NUR](https://github.com/nix-community/NUR) instead of mainline?
