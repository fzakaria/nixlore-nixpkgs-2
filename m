From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Thu, 04 Aug 2022 12:59:59 +0000
Message-ID: <183099.rc937751346@nixpkgs.nixlore.dev>
In-Reply-To: <183099.rc937154963@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.rc937154963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937751346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsis-pack-manager/default.nix b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    '';
> +
> +    cargoBuildFlags = [ "--lib" ];
> +  };
> +
> +  # setup.py has a hard requirement on running cargo build as part of the python build process.
> +  # This just makes all cargo calls succeed, since it is built with Nix
> +  fakeCargo = writeShellScriptBin "cargo" "";

Can't we tell milksnake to run true as a build command?
