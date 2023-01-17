From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Tue, 17 Jan 2023 17:12:38 +0000
Message-ID: <206995.rc1072498156@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1072447947@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1072447947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1072498156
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

It's not removed from the repo, it's not in it yet.
That matrix is part of a PR in the works.
