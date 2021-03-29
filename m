From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Mon, 29 Mar 2021 02:07:06 +0000
Message-ID: <117881.rc602975613@nixpkgs.nixlore.dev>
In-Reply-To: <117881.rc602938170@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.rc602938170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r602975613
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/lts.nix b/pkgs/development/compilers/julia/lts.nix
> @@ -0,0 +1,148 @@
> [...]
> +
> +  patches = [
> +    # Replace with patch based on PR below once merged:
> +    #   https://github.com/JuliaLang/julia/pull/40178
> +    ./julia-lts-libgit2-0.28.5-support.patch
> +    ./julia-lts-skip-tests-requiring-network.patch
> +  ];
> +  prePatch = ''

Nice catch! Fixing.
