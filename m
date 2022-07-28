From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chia: 1.3.1 -> 1.5.0
Date: Thu, 28 Jul 2022 13:29:09 +0000
Message-ID: <183100.rc932219872@nixpkgs.nixlore.dev>
In-Reply-To: <183100.rc932214768@nixpkgs.nixlore.dev>
References: <183100@nixpkgs.nixlore.dev> <183100.rc932214768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183100#discussion_r932219872
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chia-rs/default.nix b/pkgs/development/python-modules/chia-rs/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  preBuild = ''
> +    # avoid ENOENT in maturinBuildHook
> +    touch wheel/Cargo.lock
> +  '';
> +
> +  meta = with lib; {
> +    description = "Rust crate & wheel with consensus code";
> +    homepage = "https://www.chia.net/";

Not really. It's first-party and very generic. There's the [GH page](https://github.com/Chia-Network/chia_rs/), but all it says is:

> This cargo workspace contains code useful for working with the Chia network.
>
> It contains a rust crate chia (here), a python wheel api chia_rs (in wheel), and web assembly (in wasm).
