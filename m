From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zarith: 1.9 -> 1.10
Date: Thu, 17 Sep 2020 17:26:00 +0000
Message-ID: <98164.c694382063@nixpkgs.nixlore.dev>
In-Reply-To: <98164@nixpkgs.nixlore.dev>
References: <98164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98164#issuecomment-694382063
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nix-review gives:

```
2 packages failed to build:
ocamlPackages.irmin-unix ocamlPackages.nocrypto

38 packages built:
alt-ergo dune-release framac fstar google-drive-ocamlfuse jackline libbap ocamlPackages.asn1-combinators
ocamlPackages.cohttp-lwt-unix ocamlPackages.conduit-lwt-unix ocamlPackages.cryptokit ocamlPackages.curly 
ocamlPackages.eliom ocamlPackages.fiat-p256 ocamlPackages.gapi_ocaml ocamlPackages.git ocamlPackages.git-http 
ocamlPackages.git-unix ocamlPackages.graphql-cohttp ocamlPackages.irmin-git ocamlPackages.irmin-graphql 
ocamlPackages.irmin-http ocamlPackages.jwto ocamlPackages.mirage-crypto-pk ocamlPackages.ocsigen-start 
ocamlPackages.ocsigen-toolkit ocamlPackages.ocsigen_server ocamlPackages.opium ocamlPackages.otr 
ocamlPackages.prof_spacetime ocamlPackages.tls ocamlPackages.x509 ocamlPackages.zarith opa python27Packages.bap 
python37Packages.bap python38Packages.bap why3
```
