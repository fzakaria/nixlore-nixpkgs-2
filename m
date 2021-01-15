From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:48:27 +0000
Message-ID: <109461.rc558432273@nixpkgs.nixlore.dev>
In-Reply-To: <109461.rc558428807@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.rc558428807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558432273
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/plugins/bluespec.nix b/pkgs/development/compilers/yosys/plugins/bluespec.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "STATIC_BSC_PATH=${bluespec}/bin/bsc"
> +    "STATIC_BSC_LIBDIR=${bluespec}/lib"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Bluespec plugin for Yosys";
> +    license     = licenses.isc;
> +    platforms   = platforms.all;

That is, and I say this respectfully, not my problem.
