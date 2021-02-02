From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_cmdliner: init at 0.6.0
Date: Tue, 02 Feb 2021 11:35:50 +0000
Message-ID: <111641.c771574332@nixpkgs.nixlore.dev>
In-Reply-To: <111641@nixpkgs.nixlore.dev>
References: <111641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111641#issuecomment-771574332
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need help making `ppx_deriving_cmdliner` build on nixpkgs.

It currently fails with the mesage:
``` console
building
File "/nix/store/94bymhdmzmm51v31havc6yg8kzanp0ws-ocaml4.10.0-ppx_deriving-5.1/lib/ocaml/4.10.0/site-lib/ppx_deriving/dune-package", line 1, characters 11-14:
1 | (lang dune 2.8)
               ^^^
Error: Version 2.8 of dune is not supported.
Supported versions:
- 0.0
- 1.0 to 1.11
```
