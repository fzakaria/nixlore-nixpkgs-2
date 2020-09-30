From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Wed, 30 Sep 2020 21:10:47 +0000
Message-ID: <95542.rc497802643@nixpkgs.nixlore.dev>
In-Reply-To: <95542.rc492471954@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.rc492471954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r497802643
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -66,14 +73,81 @@ let
> [...]
> +  #     path = "$RUST_SRC/liballoc/lib.rs"
> +  #     [patch.crates-io.rustc-std-workspace-core]
> +  #     path = "$RUST_SRC/tools/rustc-std-workspace-core"
> +
> +  #     ${sysrootProfileToml}
> +  #     EOF
> +  #   '';
> +  # };

Correct
