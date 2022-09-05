From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_14: init at 1.14.0
Date: Mon, 05 Sep 2022 15:01:12 +0000
Message-ID: <189355.rc962989862@nixpkgs.nixlore.dev>
In-Reply-To: <189355.rc962343398@nixpkgs.nixlore.dev>
References: <189355@nixpkgs.nixlore.dev> <189355.rc962343398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189355#discussion_r962989862
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/elixir/1.14.nix b/pkgs/development/interpreters/elixir/1.14.nix
> @@ -0,0 +1,10 @@
> +{ mkDerivation }:
> +
> +# How to obtain `sha256`:
> +# nix-prefetch-url --unpack https://github.com/elixir-lang/elixir/archive/v${version}.tar.gz

Thanks for the review! Removed in the version committed as b73e0e96e3bf9644dbbf1bb4bc26aa2c87cf50e0
