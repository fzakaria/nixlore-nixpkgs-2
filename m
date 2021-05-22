From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: octave_kernel at 0.32.0, metakernel at 0.27.5
Date: Sat, 22 May 2021 17:12:59 +0000
Message-ID: <123948.rc637427984@nixpkgs.nixlore.dev>
In-Reply-To: <123948.rc637409322@nixpkgs.nixlore.dev>
References: <123948@nixpkgs.nixlore.dev> <123948.rc637409322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123948#discussion_r637427984
X-GitHub-Login: thomasjm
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

I tried various arguments, including a few different things for `format` but couldn't make it work.
