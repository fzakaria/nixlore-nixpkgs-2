From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.formulaic: init at 0.5.2
Date: Thu, 16 Feb 2023 22:06:10 +0000
Message-ID: <215155.rc1109069438@nixpkgs.nixlore.dev>
In-Reply-To: <215155.rc1109038161@nixpkgs.nixlore.dev>
References: <215155@nixpkgs.nixlore.dev> <215155.rc1109038161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215155#discussion_r1109069438
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/interface_meta/default.nix b/pkgs/development/python-modules/interface_meta/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-DSL1cS0sz1epIZaLsISwnVnkrBdshzRCWGMsZXkI8Gc=";
> +  };
> +
> +  preBuild = ''
> +    substituteInPlace pyproject.toml  \
> +      --replace 'version = "0.0.0"' 'version = "${version}"'  \
> +      --replace "enable = true" "enable = false"

Removed this line, didn't have any effect.
