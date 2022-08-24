From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cg3: init at version 1.3.7
Date: Wed, 24 Aug 2022 07:52:21 +0000
Message-ID: <188011.rc953469641@nixpkgs.nixlore.dev>
In-Reply-To: <188011.patch.44cf3379a246@nixpkgs.nixlore.dev>
References: <188011@nixpkgs.nixlore.dev> <188011.patch.44cf3379a246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188011#discussion_r953469641
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cg3/default.nix b/pkgs/development/interpreters/cg3/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  # TODO, consider optionals:
> +  # - Enable tcmalloc unless darwin?
> +  # - Enable python bindings?
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/GrammarSoft/cg3";
> +    description = "Constraint Grammar interpreter, compiler and applicator vislcg3";
> +    maintainers = [ lib.maintainers.unhammer ];

```suggestion
    maintainers = with maintainers; [ unhammer ];
```
