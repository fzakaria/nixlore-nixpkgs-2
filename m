From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Wed, 03 Nov 2021 15:57:26 +0000
Message-ID: <144253.rc742090539@nixpkgs.nixlore.dev>
In-Reply-To: <144253.rc742064445@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.rc742064445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r742090539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/cppe/default.nix b/pkgs/development/libraries/science/chemistry/cppe/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    python
> +    pybind11
> +    numpy
> +    h5py
> +    numba
> +    scipy
> +    pandas
> +    pytest

propagating pytest is a big no no because it makes it really hard to get any other version for checkPhase.
