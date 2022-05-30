From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emscripten: 3.0.0 -> 3.1.12
Date: Mon, 30 May 2022 15:50:35 +0000
Message-ID: <175358.rc884953189@nixpkgs.nixlore.dev>
In-Reply-To: <175358.patch.629e1e38c39e@nixpkgs.nixlore.dev>
References: <175358@nixpkgs.nixlore.dev> <175358.patch.629e1e38c39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175358#discussion_r884953189
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
> @@ -1,18 +1,42 @@
> [...]
> +    "lld" "wasm2js" "validator"
> +    "example" "unit"
> +    # "binaryenjs" "binaryenjs_wasm" # not building this
> +    "lit" "gtest"
> +  ];
> +  doCheck = true;
> +
>    meta = with lib; {

Ofborg failed on *-darwin, can you mark as broken or debug?
