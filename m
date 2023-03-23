From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wit-bindgen: init at 0.4.0
Date: Thu, 23 Mar 2023 01:37:43 +0000
Message-ID: <222123.rc1145578789@nixpkgs.nixlore.dev>
In-Reply-To: <222123.rc1142821318@nixpkgs.nixlore.dev>
References: <222123@nixpkgs.nixlore.dev> <222123.rc1142821318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222123#discussion_r1145578789
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wit-bindgen/default.nix b/pkgs/tools/misc/wit-bindgen/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "wit-bindgen";
> +    rev = "wit-bindgen-cli-${version}";
> +    hash = "sha256-OLBuzYAeUaJrn9cUqw6nStE468TqTUXeUnfkdMO0D3w=";
> +  };
> +
> +  cargoHash = "sha256-blaSgQZweDmkiU0Tck9qmIgpQGDZhgxb1+hs6a4D6Qg=";
> +
> +  # Some tests fail because they need network access to install the `wasm32-unknown-unknown` target.

Maybe nothing for now. We surely can have better support for wasm in nixpkgs later on.
