From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Introduce `types.raw` and `types.unconditional`
Date: Tue, 07 Dec 2021 18:59:02 +0000
Message-ID: <132448.rc764280826@nixpkgs.nixlore.dev>
In-Reply-To: <132448.rc738304852@nixpkgs.nixlore.dev>
References: <132448@nixpkgs.nixlore.dev> <132448.rc738304852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132448#discussion_r764280826
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -201,6 +210,16 @@ Value types are types that take a value parameter.
> [...]
> 
> +`types.unconditional` *`t`*
> +
> +:   The same as *`t`*, but without full support for conditional definitions
> +    using `lib.mkIf <cond>`. This has the advantage that when used as the
> +    element type in `types.attrsOf` and `types.listOf`, the attribute keys and
> +    the list length respectively can be known without evaluating each
> +    individual attribute/list value strictly, making these structures lazy.

Applied!
