From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Mon, 11 Sep 2023 19:52:48 +0000
Message-ID: <252218.rc1322008118@nixpkgs.nixlore.dev>
In-Reply-To: <252218.patch.7f9a51dae796@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev> <252218.patch.7f9a51dae796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#discussion_r1322008118
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    "-DPXR_BUILD_IMAGING=ON"
> +    "-DPXR_BUILD_USD_IMAGING=ON"
> +    "-DPXR_BUILD_USDVIEW=ON"
> +    "-DPXR_BUILD_DOCUMENTATION=ON"
> +    "-DPXR_BUILD_PYTHON_DOCUMENTATION=ON"
> +    "-DPXR_BUILD_EMBREE_PLUGIN=ON"
> +    "-DPXR_BUILD_ALEMBIC_PLUGIN=ON"
> +    # "-DPXR_ENABLE_MATERIALX_SUPPORT=ON"

Could you provide a comment as to why this is disabled?
