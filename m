From: "FintanH" <FintanH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-nextest: init at 0.9.9
Date: Fri, 11 Mar 2022 08:39:58 +0000
Message-ID: <163126.rc824497463@nixpkgs.nixlore.dev>
In-Reply-To: <163126.rc824248328@nixpkgs.nixlore.dev>
References: <163126@nixpkgs.nixlore.dev> <163126.rc824248328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163126#discussion_r824497463
X-GitHub-Login: FintanH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-nextest/default.nix b/pkgs/development/tools/rust/cargo-nextest/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    Security
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "A next-generation test runner for Rust.";

> [No period](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes) at the end.

Thanks, missed that :)

> The removal of the "marketing blabla" is opinionated.

Haha sure, I simply copied it from their `Cargo.toml`. I'll shorten here :)
