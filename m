From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: init at 1.7.6
Date: Wed, 23 Jun 2021 12:06:10 +0000
Message-ID: <127880.rc657028981@nixpkgs.nixlore.dev>
In-Reply-To: <127880.patch.02c2cfc53e9a@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev> <127880.patch.02c2cfc53e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880#discussion_r657028981
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    python3
> +  ];
> +
> +  PYSCF_INC_DIR="${libcint}:${libxc}:${xcfun}";
> +
> +  # The test suite is very sensitive to the file system and built only correctly on tmpfs.
> +  # Therefore disabled.
> +  doCheck = false;

Can ofBorg build it when you turn on the tests?
