From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn,python3Packages.tiny-cuda-nn: init 1.6
Date: Thu, 09 Mar 2023 22:35:25 +0000
Message-ID: <218166.rc1131695494@nixpkgs.nixlore.dev>
In-Reply-To: <218166.rc1131554560@nixpkgs.nixlore.dev>
References: <218166@nixpkgs.nixlore.dev> <218166.rc1131554560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218166#discussion_r1131695494
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix b/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +      cuda_nvcc
> +      libcublas
> +      libcusparse
> +      libcusolver
> +    ];
> +  };
> +in
> +  stdenv.mkDerivation (finalAttrs: {

tbh i haven't done much work on packages that are half python/half cpp... so i'm not sure what the recommended pattern is. It just struck me as a bit more complex this way. But if this is the recommendation I can't object to that. Do you have a link to the docs you're referring to?
