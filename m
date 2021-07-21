From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.tezos-*: init at 8.3
Date: Wed, 21 Jul 2021 13:52:04 +0000
Message-ID: <130640.rc673992778@nixpkgs.nixlore.dev>
In-Reply-To: <130640@nixpkgs.nixlore.dev>
References: <130640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130640#discussion_r673992778
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tezos/protocol-updater.nix b/pkgs/development/ocaml-modules/tezos/protocol-updater.nix
> @@ -0,0 +1,20 @@
> [...]
> +, buildDunePackage
> +, tezos-stdlib
> +, tezos-protocol-compiler
> +, tezos-shell-context
> +}:
> +
> +buildDunePackage {
> +  pname = "tezos-protocol-updater";

This package is not reachable from `ocamlPackages`.
