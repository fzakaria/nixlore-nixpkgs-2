From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_cmdliner: init at 0.6.0
Date: Wed, 10 Feb 2021 11:41:24 +0000
Message-ID: <111641.c776650098@nixpkgs.nixlore.dev>
In-Reply-To: <111641@nixpkgs.nixlore.dev>
References: <111641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111641#issuecomment-776650098
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`comby` (from https://github.com/NixOS/nixpkgs/pull/76828) is also affected by this problem:
and it is not related to `ppx`
```
File "/nix/store/5j7s3mgkvx6l0cgk7wvrbzznfq4msbaw-ocaml4.10.0-core_kernel-0.14.0/lib/ocaml/4.10.0/site-lib/core_kernel/dune-package", line 1, characters 11-14:
1 | (lang dune 2.8)
               ^^^
Error: Version 2.8 of dune is not supported.
Supported versions:
- 0.0
- 1.0 to 1.11
Done: 0/0 (jobs: 0)
```
