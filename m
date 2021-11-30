From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Tue, 30 Nov 2021 20:16:02 +0000
Message-ID: <146795.rc759627310@nixpkgs.nixlore.dev>
In-Reply-To: <146795.rc759584891@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev> <146795.rc759584891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#discussion_r759627310
X-GitHub-Login: Madouura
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

Is there any nix magic we can do to get around the seemingly hard-coded paths?
