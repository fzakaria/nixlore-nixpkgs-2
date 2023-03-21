From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: normalize version name
Date: Tue, 21 Mar 2023 19:10:30 +0000
Message-ID: <222402.rc1143880506@nixpkgs.nixlore.dev>
In-Reply-To: <222402.rc1143869593@nixpkgs.nixlore.dev>
References: <222402@nixpkgs.nixlore.dev> <222402.rc1143869593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222402#discussion_r1143880506
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -14,15 +14,15 @@ nixpkgs follows the [official elixir deprecation schedule](https://hexdocs.pm/el
>  
>  All BEAM-related expressions are available via the top-level `beam` attribute, which includes:
>  
> -- `interpreters`: a set of compilers running on the BEAM, including multiple Erlang/OTP versions (`beam.interpreters.erlangR22`, etc), Elixir (`beam.interpreters.elixir`) and LFE (Lisp Flavoured Erlang) (`beam.interpreters.lfe`).
> +- `interpreters`: a set of compilers running on the BEAM, including multiple Erlang/OTP versions (`beam.interpreters.erlang_22`, etc), Elixir (`beam.interpreters.elixir`) and LFE (Lisp Flavoured Erlang) (`beam.interpreters.lfe`).
>  
>  - `packages`: a set of package builders (Mix and rebar3), each compiled with a specific Erlang/OTP version, e.g. `beam.packages.erlang22`.

I wouldn't mind dropping older versions. But I think that should be done in another PR. There are also updates pending + many other things... like scope doesn't allow for overrides. I have a list, but too many things at once. =/ I don't know how you can do so much.

I'd prefer to stick to the name change here, specifically `R` -> `_`.
