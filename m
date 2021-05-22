From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unscd: init at 0.53
Date: Sat, 22 May 2021 13:46:15 +0000
Message-ID: <124019.rc637405994@nixpkgs.nixlore.dev>
In-Reply-To: <124019.patch.410d75bcae65@nixpkgs.nixlore.dev>
References: <124019@nixpkgs.nixlore.dev> <124019.patch.410d75bcae65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124019#discussion_r637405994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/unscd/default.nix b/pkgs/os-specific/linux/unscd/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      sha256 = "1ipwmbfwm65yisy74nig9960vxpjx683l3skgxfgssfx1jb9z2mc";
> +    })
> +  ];
> +
> +  buildInputs = [ systemd ];
> +
> +  buildPhase = ''
> +    gcc -Wall \

This should probably use the NIX_CFLAGS_COMPILE or similar instead of overwriting buildPhase.
