From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.functorch: init at 0.1.1
Date: Thu, 26 May 2022 06:07:23 +0000
Message-ID: <174248.rc882345708@nixpkgs.nixlore.dev>
In-Reply-To: <174248.rc881045439@nixpkgs.nixlore.dev>
References: <174248@nixpkgs.nixlore.dev> <174248.rc881045439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174248#discussion_r882345708
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/functorch/default.nix b/pkgs/development/python-modules/functorch/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  # `setup.py` imports `torch.utils.cpp_extension`.
> +  nativeBuildInputs = [
> +    ninja
> +    pytorch
> +    which
> +  ];
> +
> +  # Tests require expecttest which is not yet packaged as of 2022-05-24.

Done in https://github.com/NixOS/nixpkgs/pull/174248/commits/b63b1f2266b7d748002e97566bf45b8f5f17d51f
