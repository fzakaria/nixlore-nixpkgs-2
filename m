From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: init at 1.7.6
Date: Wed, 23 Jun 2021 13:57:33 +0000
Message-ID: <127880.rc657128525@nixpkgs.nixlore.dev>
In-Reply-To: <127880.rc657112017@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev> <127880.rc657112017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880#discussion_r657128525
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    scipy
> +    h5py
> +    python3
> +  ];
> +
> +  PYSCF_INC_DIR="${libcint}:${libxc}:${xcfun}";
> +
> +  doCheck = true;

checkInputs is probably empty. I can't run any of the tests on my machine unfortunately. As mentioned above I have probably some file system issues. But at least it doesn't use pytest or anything as far as I can see.
