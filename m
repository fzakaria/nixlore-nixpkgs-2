From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Fri, 21 Apr 2023 17:14:56 +0000
Message-ID: <227420.rc1174003891@nixpkgs.nixlore.dev>
In-Reply-To: <227420.rc1173972675@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.rc1173972675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1174003891
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/bin.nix b/pkgs/development/python-modules/openai-triton/bin.nix
> @@ -0,0 +1,70 @@
> [...]
> +    homepage = "https://github.com/openai/triton/";
> +    changelog = "https://github.com/openai/triton/releases/tag/v${version}";
> +    # Includes ptxas, but redistributions of the binary are not limited.
> +    # https://docs.nvidia.com/cuda/eula/index.html
> +    # https://www.intel.com/content/www/us/en/developer/articles/license/onemkl-license-faq.html
> +    # torch's license is BSD3.
> +    # torch-bin includes CUDA and MKL binaries, therefore unfreeRedistributable is set.
> +    license = licenses.unfreeRedistributable;

Ofborg will tell us with something went wrong
