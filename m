From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Tue, 17 Jan 2023 16:46:45 +0000
Message-ID: <206995.rc1072452884@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1072447947@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1072447947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1072452884
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hip/default.nix b/pkgs/development/compilers/hip/default.nix
> @@ -160,10 +160,26 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
> +      "803"
> +      "900"
> +      "906"
> +      "908"
> +      "90a"
> +      "1010"
> +      "1012"
> +      "1030"

We can only really go by what's in the [target matrix](https://github.com/RadeonOpenCompute/ROCm/blob/77cbac4abab13046ee93d8b5bf410684caf91145/README.md#library-target-matrix).
I believe we need to hard-code this and update it for now, hopefully that may change upstream in the future.
