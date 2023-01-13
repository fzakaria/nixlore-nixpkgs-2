From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: Add matter support
Date: Fri, 13 Jan 2023 21:20:07 +0000
Message-ID: <210297.rc1070072359@nixpkgs.nixlore.dev>
In-Reply-To: <210297.patch.2ec1b3609aed@nixpkgs.nixlore.dev>
References: <210297@nixpkgs.nixlore.dev> <210297.patch.2ec1b3609aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210297#discussion_r1070072359
X-GitHub-Login: SuperSandro2000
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

just that it is not forgotten in the chat history

https://files.pythonhosted.org/packages/cp37/h/home_assistant_chip_core/home_assistant_chip_core-2022.12.0-cp37-abi3-manylinux_2_31_x86_64.whl
