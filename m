From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systems/architecture: add nehalem, microarchitecture levels
Date: Sat, 31 Dec 2022 00:40:34 +0000
Message-ID: <208398.rc1059557045@nixpkgs.nixlore.dev>
In-Reply-To: <208398.rc1059500400@nixpkgs.nixlore.dev>
References: <208398@nixpkgs.nixlore.dev> <208398.rc1059500400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208398#discussion_r1059557045
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
> @@ -28,6 +29,12 @@ rec {
>      znver1         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2"          "fma"        ];
>      znver2         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2"          "fma"        ];
>      znver3         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2"          "fma"        ];
> +    # Microarchitecture levels
> +    # https://en.wikipedia.org/wiki/X86-64#Microarchitecture_levels
> +    x86-64         = [ ];
> +    x86-64-v2      = [ "sse3" "ssse3" "sse4_1" "sse4_2"                                                  ];

Sorry I misunderstood you because of the context of the other question. if this [site](https://en.wikichip.org/wiki/intel/microarchitectures/nehalem_(client) ) is correct Nehalem does not support AES instructions. 
As this CPU type is also the chosen as transition CPU type it should be pretty non theoretical.
