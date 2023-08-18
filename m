From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] molecule: init at 5.1.0, python310Packages.molecule-plugins: init at 23.4.1
Date: Fri, 18 Aug 2023 16:42:54 +0000
Message-ID: <241313.rc1298655398@nixpkgs.nixlore.dev>
In-Reply-To: <241313.patch.1d37534b1c1a@nixpkgs.nixlore.dev>
References: <241313@nixpkgs.nixlore.dev> <241313.patch.1d37534b1c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241313#discussion_r1298655398
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/molecule/plugins.nix b/pkgs/development/python-modules/molecule/plugins.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "molecule"
> +  ];
> +
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +    setuptools-scm
> +  ];
> +

Can we set `passthru.optional-dependencies`?
https://github.com/ansible-community/molecule-plugins/blob/7eab71d0da547914e46a1110c56d4ac949b9bce9/pyproject.toml#L51
