From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chia: unbreak
Date: Thu, 01 Jul 2021 07:32:17 +0000
Message-ID: <128498.rc662049792@nixpkgs.nixlore.dev>
In-Reply-To: <128498.rc661037733@nixpkgs.nixlore.dev>
References: <128498@nixpkgs.nixlore.dev> <128498.rc661037733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128498#discussion_r662049792
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
> @@ -16,14 +16,14 @@ python3Packages.buildPythonApplication rec {
> [...]
>      # Allow later websockets release, https://github.com/Chia-Network/chia-blockchain/pull/6304
>      (fetchpatch {
>        name = "later-websockets.patch";
>        url = "https://github.com/Chia-Network/chia-blockchain/commit/a188f161bf15a30e8e2efc5eec824e53e2a98a5b.patch";
>        sha256 = "1s5qjhd4kmi28z6ni7pc5n09czxvh8qnbwmnqsmms7cpw700g78s";
>      })
> +    # tweak version requirements to what's available in Nixpkgs
> +    ./dependencies.patch

Indeed
