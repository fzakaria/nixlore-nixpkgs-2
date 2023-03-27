From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Mon, 27 Mar 2023 08:56:15 +0000
Message-ID: <222273.rc1149000468@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1148669498@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1148669498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1149000468
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,234 @@
> [...]
> +    ''
> +    # The rest (including buildPhase) is relative to ./python/
> +    + ''
> +      cd python/
> +    ''
> +    # Work around download_and_copy_ptxas()
> +    + ''
> +      dst_cuda="$PWD/triton/third_party/cuda/bin"

I'm happy to shorten this if there's a way, but I want to keep comments out of the strings (and out of outPaths)
