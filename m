From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Fri, 25 Aug 2023 17:42:06 +0000
Message-ID: <249464.rc1305961856@nixpkgs.nixlore.dev>
In-Reply-To: <249464@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1305961856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/packages/kikit.nix b/pkgs/applications/science/electronics/kicad/packages/kikit.nix
> @@ -0,0 +1,45 @@
> [...]
> +, zip
> +, python3
> +, package
> +, thirdPartyPackagePath
> +}:
> +let
> +  python = python3.withPackages (ps: with ps; [ click ]);
> +  kikit = python3.pkgs.kikit;

This should probably live in the python env
