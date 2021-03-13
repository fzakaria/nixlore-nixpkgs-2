From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.cuda.cuda-{,library-}sample_*: Init at supported CUDA toolkit versions
Date: Sat, 13 Mar 2021 23:02:09 +0000
Message-ID: <115994.rc593812448@nixpkgs.nixlore.dev>
In-Reply-To: <115994.rc593804017@nixpkgs.nixlore.dev>
References: <115994@nixpkgs.nixlore.dev> <115994.rc593804017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115994#discussion_r593812448
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cuda/cuda-samples/generic.nix b/pkgs/test/cuda/cuda-samples/generic.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    inherit sha256;
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  propagatedBuildInputs = [ cudatoolkit ];

Yes I suppose it is just exes.
