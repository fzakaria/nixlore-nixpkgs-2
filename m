From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Tue, 08 Feb 2022 19:13:06 +0000
Message-ID: <155108.rc801974238@nixpkgs.nixlore.dev>
In-Reply-To: <155108.rc801796337@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.rc801796337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r801974238
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -0,0 +1,169 @@
> [...]
> +, flex
> +, fftw
> +, gfortran
> +, lapack
> +, libtool_2
> +, mpi
> +, suitesparse
> +, trilinos # if compiling with MPI so trilinos must be! Pass the correct one.

Good idea. Done. Thanks.
