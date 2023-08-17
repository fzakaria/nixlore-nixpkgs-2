From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.json-stream: 2.3.0 -> 2.3.2, python311Packages.json-stream-rs-tokenizer: 0.4.16 -> 0.4.22
Date: Thu, 17 Aug 2023 07:33:56 +0000
Message-ID: <249642.rc1296794364@nixpkgs.nixlore.dev>
In-Reply-To: <249642.rc1296724191@nixpkgs.nixlore.dev>
References: <249642@nixpkgs.nixlore.dev> <249642.rc1296724191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249642#discussion_r1296794364
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix b/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
> @@ -1,69 +1,48 @@
> [...]
> +    setuptools
> +    setuptools-rust
> +    wheel
>    ];
>  
> -  buildInputs = lib.optionals stdenv.isDarwin [
> -    darwin.libiconv
> -  ];

Upps, wrong state committed. Thanks for checking.
