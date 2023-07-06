From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Thu, 06 Jul 2023 12:56:14 +0000
Message-ID: <241528.rc1254399069@nixpkgs.nixlore.dev>
In-Reply-To: <241528.rc1254324095@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.rc1254324095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1254399069
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,112 @@
> [...]
> +            echo -e "#!/bin/bash\nzig_inst -q -f $1\n" > "''${ZIG_UPDATE}"
> +           chmod a+x "''${ZIG_UPDATE}"
> +          fi
> +          PATH_add "''${ZIG_DIR}"
> +          PATH_add "./zig-cache/bin"
> +          PATH_add "./zig-out/bin"
> +          echo "Using zig $1"
> +        }

Done
