From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-toml-lint: init at 0.1.1
Date: Sun, 02 Jul 2023 06:41:12 +0000
Message-ID: <241009.rc1249282043@nixpkgs.nixlore.dev>
In-Reply-To: <241009.patch.0a29e2431f87@nixpkgs.nixlore.dev>
References: <241009@nixpkgs.nixlore.dev> <241009.patch.0a29e2431f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241009#discussion_r1249282043
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-toml-lint/default.nix b/pkgs/development/tools/rust/cargo-toml-lint/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "0.1.1";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-U3y9gnFvkqJmyFqRAUQorJQY0iRzAE9UUXzFmgZIyaM=";
> +  };
> +
> +  cargoSha256 = "sha256-ujdekIucqes2Wya4jwTMLstb8JMptbAlqYhgMxfp2gg=";

Likewise here we can use `cargoHash =` instead of `cargoSha256 =`.
