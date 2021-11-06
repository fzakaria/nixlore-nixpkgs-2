From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Sat, 06 Nov 2021 22:37:10 +0000
Message-ID: <141583.rc744175964@nixpkgs.nixlore.dev>
In-Reply-To: <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r744175964
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/preload.nix b/nixos/modules/programs/preload.nix
> @@ -0,0 +1,215 @@
> [...]
> +      doscan = ${cfg.doscan}
> +      dopredict = ${cfg.dopredict}
> +      autosave = ${cfg.autosave}
> +      mapprefix = ${cfg.mapprefix}
> +      exeprefix = ${cfg.exeprefix}
> +      processes = ${cfg.processes}
> +      sortstrategy = ${cfg.sortstrategy}
> +    '';

Please use rfc42 style options. then we wont have to have so many separate options.
