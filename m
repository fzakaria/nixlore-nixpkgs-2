From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ligo: 0.60.0 -> 0.64.2
Date: Tue, 02 May 2023 14:54:35 +0000
Message-ID: <228539.rc1182668665@nixpkgs.nixlore.dev>
In-Reply-To: <228539.patch.3584ce2fa914@nixpkgs.nixlore.dev>
References: <228539@nixpkgs.nixlore.dev> <228539.patch.3584ce2fa914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228539#discussion_r1182668665
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tezos-rust-libs/default.nix b/pkgs/development/libraries/tezos-rust-libs/default.nix
> @@ -1,37 +1,48 @@
> [...]
> -    cp -r rustc-bls12-381/include $out/include
> -    cp -r librustzcash/include $out
> -    cp -r $out/lib $out/tmp
> -    mkdir $out/lib/tezos-rust-libs
> -    mv $out/tmp/ $out/lib/tezos-rust-libs/
> +  preBuild = null;
> +
> +  buildPhase = ''

runHook missing
