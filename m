From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.json-data-encoding: 0.10 -> 0.11
Date: Sat, 26 Mar 2022 10:13:58 +0000
Message-ID: <165628.c1079655538@nixpkgs.nixlore.dev>
In-Reply-To: <165628@nixpkgs.nixlore.dev>
References: <165628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165628#issuecomment-1079655538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 165628` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- ligo: log was empty
- ocamlPackages.ezresto: log was empty
- ocamlPackages.ezresto-directory: log was empty
- ocamlPackages.resto-json: plain log <https://termbin.com/y2f6>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/7a6810ab7a73e7f496e73a98f769098f/raw/index.html>

34 packages built:

- ocamlPackages.data-encoding
- ocamlPackages.json-data-encoding
- ocamlPackages.json-data-encoding-bson
- ocamlPackages.tezos-base
- ocamlPackages.tezos-base-test-helpers
- ocamlPackages.tezos-clic
- ocamlPackages.tezos-client-base
- ocamlPackages.tezos-context
- ocamlPackages.tezos-crypto
- ocamlPackages.tezos-error-monad
- ocamlPackages.tezos-event-logging
- ocamlPackages.tezos-event-logging-test-helpers
- ocamlPackages.tezos-micheline
- ocamlPackages.tezos-mockup-proxy
- ocamlPackages.tezos-mockup-registration
- ocamlPackages.tezos-p2p
- ocamlPackages.tezos-p2p-services
- ocamlPackages.tezos-protocol-environment
- ocamlPackages.tezos-protocol-environment-structs
- ocamlPackages.tezos-proxy
- ocamlPackages.tezos-requester
- ocamlPackages.tezos-rpc
- ocamlPackages.tezos-rpc-http
- ocamlPackages.tezos-rpc-http-client
- ocamlPackages.tezos-rpc-http-client-unix
- ocamlPackages.tezos-sapling
- ocamlPackages.tezos-shell-context
- ocamlPackages.tezos-shell-services
- ocamlPackages.tezos-shell-services-test-helpers
- ocamlPackages.tezos-signer-backends
- ocamlPackages.tezos-signer-services
- ocamlPackages.tezos-stdlib-unix
- ocamlPackages.tezos-version
- ocamlPackages.tezos-workers

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ocamlPackages.json-data-encoding:

An avoidable string conversion got detected: `    rev = "${version}";`
Please do not convert variables to a string without modifying them but use them directly instead.
