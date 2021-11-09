From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 09 Nov 2021 16:24:58 +0000
Message-ID: <144253.rc745788791@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.938a9e00c5b2@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.938a9e00c5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r745788791
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cppe/default.nix b/pkgs/development/python-modules/cppe/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  checkInputs = [
> +    numpy
> +    h5py
> +    numba
> +    scipy
> +    pandas
> +    polarizationsolver
> +    pytestCheckHook

I generally prefer to sort these alphabetically, with ``pytestCheckHook`` at the top.
