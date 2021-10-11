From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.tezos-*: 8.3 -> 10.2
Date: Mon, 11 Oct 2021 09:23:04 +0000
Message-ID: <134424.rc725942998@nixpkgs.nixlore.dev>
In-Reply-To: <134424.rc725526760@nixpkgs.nixlore.dev>
References: <134424@nixpkgs.nixlore.dev> <134424.rc725526760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134424#discussion_r725942998
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tezos/lwt-result-stdlib.nix b/pkgs/development/ocaml-modules/tezos/lwt-result-stdlib.nix
> @@ -2,30 +2,29 @@
> [...]
> -, crowbar
> +, tezos-test-helpers
>  }:
>  
> -if lib.versionAtLeast ocaml.version "4.12" then
> -  throw "tezos-lwt-result-stdlib-${tezos-stdlib.version} is not available for OCaml > 4.10"
> -else
> -

No you are correct, it's the next version of tezos that supports 4.12, sorry
