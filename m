From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support.ocaml.dune: check for minimalOCamlVersion typo
Date: Thu, 10 Jun 2021 23:21:37 +0000
Message-ID: <126488.c859149640@nixpkgs.nixlore.dev>
In-Reply-To: <126488@nixpkgs.nixlore.dev>
References: <126488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126488#issuecomment-859149640
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good! The `minimalOCamlVersion` attribute makes no sense to `stdenv.mkDerivation`. Can you please remove it from the `args` set before it is passed to `mkDerivation`? (There is a primitive `removeAttrs` that can be used for this purpose.)

Removed only `minimalOCamlVersion`.

Realize I have only changed `pkgs/build-support/ocaml/dune.nix`, default.nix and oasis.nix are unchanged. Should I extend the check+filter to default/oasis?
