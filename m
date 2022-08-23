From: "unhammer" <unhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cg3: init at version 1.3.7
Date: Tue, 23 Aug 2022 17:20:34 +0000
Message-ID: <188011.rc952920381@nixpkgs.nixlore.dev>
In-Reply-To: <188011.rc952610900@nixpkgs.nixlore.dev>
References: <188011@nixpkgs.nixlore.dev> <188011.rc952610900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188011#discussion_r952920381
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cg3/default.nix b/pkgs/development/interpreters/cg3/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  # TODO: tcmalloc unless darwin?
> +  # option(ENABLE_PYTHON_BINDINGS "Set to ON to build the Python wrapper" OFF)
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/GrammarSoft/cg3";
> +    description = "Constraint Grammar interpreter, compiler and applicator vislcg3";
> +    maintainers = [ lib.maintainers ];

Oh I wasn't sure about that one. Should I add myself to maintainers/maintainers-list.nix?
