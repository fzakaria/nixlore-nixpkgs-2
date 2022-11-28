From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Mon, 28 Nov 2022 09:02:43 +0000
Message-ID: <202526.rc1033278260@nixpkgs.nixlore.dev>
In-Reply-To: <202526.patch.8e137824d636@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev> <202526.patch.8e137824d636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#discussion_r1033278260
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
> @@ -28,6 +28,11 @@ rec {
>      znver1         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2"          "fma"        ];
>      znver2         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2"          "fma"        ];
>      znver3         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2"          "fma"        ];
> +    # Microarchitecture levels
> +    x86_64-v1      = [ ];
> +    x86_64-v2      = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes"                                    ];

Also aes is not part of any Microarchitecture level
