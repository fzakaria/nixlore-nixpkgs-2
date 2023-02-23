From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos-render-docs: add manual html renderer, use it for the nixos manual
Date: Thu, 23 Feb 2023 15:55:26 +0000
Message-ID: <217342.c1442023374@nixpkgs.nixlore.dev>
In-Reply-To: <217342@nixpkgs.nixlore.dev>
References: <217342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217342#issuecomment-1442023374
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that seems unrelated at first glance? so far we've done nothing to the nixpkgs manual (that we can recall), it's all been localized to `./nixos` :confused: 

**edit** cannot reproduce that error on x86_64-linux it seems. we did mange to get a failure from a non-cleaned `doc-support` dir, but that's different:
```
nixpkgs-manual> unpacking sources
nixpkgs-manual> unpacking source archive /nix/store/hxxf85q93zgvfd1fz6wmphacb1fr7n1k-doc
nixpkgs-manual> source root is doc
nixpkgs-manual> patching sources
nixpkgs-manual> ln: failed to create symbolic link './doc-support/result': File exists
nixpkgs-manual> /nix/store/b09v23lirgvci3wzszh22mbkdfj0h0yq-stdenv-linux/setup: line 130: pop_var_context: head of shell_variables not a function context
```
