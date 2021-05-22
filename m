From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: octave_kernel at 0.32.0, metakernel at 0.27.5
Date: Sat, 22 May 2021 14:16:24 +0000
Message-ID: <123948.rc637409322@nixpkgs.nixlore.dev>
In-Reply-To: <123948.patch.30013a617464@nixpkgs.nixlore.dev>
References: <123948@nixpkgs.nixlore.dev> <123948.patch.30013a617464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123948#discussion_r637409322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/octave/kernel.nix b/pkgs/applications/editors/jupyter-kernels/octave/kernel.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  buildInputs = [ metakernel ipykernel ];
> +
> +  # Tests require jupyter_kernel_test to run, but it hasn't seen a
> +  # release since 2017 and seems slightly abandoned.
> +  # Doing fetchPypi on it doesn't work, even though it exists here:
> +  # https://pypi.org/project/jupyter_kernel_test/.

Did you try something like https://github.com/NixOS/nixpkgs/blob/7f651d15e2a370e253f10e21c396ed0b8d52e3b6/pkgs/development/python-modules/geojson/default.nix#L10 ?
