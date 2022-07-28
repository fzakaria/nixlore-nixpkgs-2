From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 22:51:50 +0000
Message-ID: <176557.rc932737267@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932737267
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -415,3 +475,120 @@ import ./make-test-python.nix
> [...]
> +```
> +
> +And finally, some tests truly form a matrix, as they have two (or more) parameters, such as this example, producing the 6 test derivations that form the Cartesian product of `backend` and `testsuite`.
> +
> +Note that the modules inside `module` submodule can access their parent's module
> +arguments through the lexical scope, where the matrix choice has not been decided
> +yet. Any such parameters must be ignored or repeated inside the `module` submodule
> +to get the final value.

I really don't understand what this means. How exactly can the `module` submodules access their parent's argument? How would one get the final value? If this is important, please expand this note into a full example.
