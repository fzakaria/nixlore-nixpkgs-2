From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: Add matter support
Date: Sat, 14 Jan 2023 04:07:02 +0000
Message-ID: <210297.rc1070212143@nixpkgs.nixlore.dev>
In-Reply-To: <210297.rc1070072359@nixpkgs.nixlore.dev>
References: <210297@nixpkgs.nixlore.dev> <210297.rc1070072359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210297#discussion_r1070212143
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/home-assistant-chip-core/default.nix b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    "aarch64-linux" = fetchurl {
> +      url = "https://files.pythonhosted.org/packages/38/04/a5886ac7356d1202ec6586bf01e24201fefc52d10f54795229558b81f039/home_assistant_chip_core-2022.12.0-cp37-abi3-manylinux_2_31_aarch64.whl";
> +      hash = "sha256-oNqrvbzXeXpMG3v9RK6kppONH4n7xLVaJCEFXxVj2jE=";
> +    };
> +    "x86_64-linux" = fetchurl {
> +      url = "https://files.pythonhosted.org/packages/8b/3a/5c68a504407188c3b6b183fc2958b4fe5aafe17ebc0c442f1e3587c090c7/home_assistant_chip_core-2022.12.0-cp37-abi3-manylinux_2_31_x86_64.whl";
> +      hash = "sha256-S5n1MUig8ZDSLgWeVmu+5qLZ4kfHQUC9qZcVfM8rPvw=";
> +    };

Wondering if this is an improvement at all.

[`140fd27` (#210297)](https://github.com/NixOS/nixpkgs/pull/210297/commits/140fd2715d1787af3db0a8cb5d76950ff0c7fb0d)
