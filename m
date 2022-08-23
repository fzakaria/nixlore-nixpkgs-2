From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cg3: init at version 1.3.7
Date: Tue, 23 Aug 2022 13:15:09 +0000
Message-ID: <188011.rc952613313@nixpkgs.nixlore.dev>
In-Reply-To: <188011.patch.44cf3379a246@nixpkgs.nixlore.dev>
References: <188011@nixpkgs.nixlore.dev> <188011.patch.44cf3379a246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188011#discussion_r952613313
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cg3/default.nix b/pkgs/development/interpreters/cg3/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  # TODO: tcmalloc unless darwin?
> +  # option(ENABLE_PYTHON_BINDINGS "Set to ON to build the Python wrapper" OFF)
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/GrammarSoft/cg3";
> +    description = "Constraint Grammar interpreter, compiler and applicator vislcg3";
> +    maintainers = [ lib.maintainers ];
> +    license = licenses.gpl3;

Files seem to use the gpl3plus version of the license (https://github.com/GrammarSoft/cg3/blob/990ac64551827508d32f78895a09b1ff331a4c24/src/ApertiumApplicator.cpp#L11)
