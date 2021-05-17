From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-packages: drop erlang R18 R19 R20
Date: Mon, 17 May 2021 11:45:36 +0000
Message-ID: <123333.rc633459913@nixpkgs.nixlore.dev>
In-Reply-To: <123333.patch.ee011abd8c49@nixpkgs.nixlore.dev>
References: <123333@nixpkgs.nixlore.dev> <123333.patch.ee011abd8c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123333#discussion_r633459913
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -8,9 +8,9 @@ In this document and related Nix expressions, we use the term, _BEAM_, to descri
>  
>  All BEAM-related expressions are available via the top-level `beam` attribute, which includes:
>  
> -- `interpreters`: a set of compilers running on the BEAM, including multiple Erlang/OTP versions (`beam.interpreters.erlangR19`, etc), Elixir (`beam.interpreters.elixir`) and LFE (Lisp Flavoured Erlang) (`beam.interpreters.lfe`).
> +- `interpreters`: a set of compilers running on the BEAM, including multiple Erlang/OTP versions (`beam.interpreters.erlangR22`, etc), Elixir (`beam.interpreters.elixir`) and LFE (Lisp Flavoured Erlang) (`beam.interpreters.lfe`).
>  
> -- `packages`: a set of package builders (Mix and rebar3), each compiled with a specific Erlang/OTP version, e.g. `beam.packages.erlangR19`.
> +- `packages`: a set of package builders (Mix and rebar3), each compiled with a specific Erlang/OTP version, e.g. `beam.packages22`.

packages22 -> packages.erlangR22
