From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.functorch: init at 0.1.1
Date: Tue, 24 May 2022 22:59:06 +0000
Message-ID: <174248.rc881045439@nixpkgs.nixlore.dev>
In-Reply-To: <174248.patch.65450bdd42b9@nixpkgs.nixlore.dev>
References: <174248@nixpkgs.nixlore.dev> <174248.patch.65450bdd42b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174248#discussion_r881045439
X-GitHub-Login: SomeoneSerge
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

Might be worth packaging. Unfortunately, it comes up rather regularly, I even keep an [expression](https://github.com/SomeoneSerge/pkgs/blob/master/pkgs/ezy-expecttest.nix) for it
