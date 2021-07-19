From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.tezos-*: init at 8.3
Date: Mon, 19 Jul 2021 14:12:24 +0000
Message-ID: <130640.rc672334946@nixpkgs.nixlore.dev>
In-Reply-To: <130640.rc672326762@nixpkgs.nixlore.dev>
References: <130640@nixpkgs.nixlore.dev> <130640.rc672326762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130640#discussion_r672334946
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1233,6 +1233,41 @@ let
> [...]
> +    tezos-embedded-protocol-008-PtEdo2Zk = callPackage ../development/ocaml-modules/tezos/embedded-protocol-008-PtEdo2Zk.nix { };
> +    tezos-embedded-protocol-demo-noops = callPackage ../development/ocaml-modules/tezos/embedded-protocol-demo-noops.nix { };
> +    tezos-error-monad = callPackage ../development/ocaml-modules/tezos/error-monad.nix { };
> +    tezos-event-logging = callPackage ../development/ocaml-modules/tezos/event-logging.nix { };
> +    tezos-lmdb = callPackage ../development/ocaml-modules/tezos/lmdb.nix { };
> +    tezos-lwt-result-stdlib = callPackage ../development/ocaml-modules/tezos/lwt-result-stdlib.nix { };
> +    tezos-micheline = callPackage ../development/ocaml-modules/tezos/micheline.nix { };
> +    tezos-mockup-registration = callPackage ../development/ocaml-modules/tezos/mockup-registration.nix { };

I screwed something up when removing things it seems, I'll fix the issues
