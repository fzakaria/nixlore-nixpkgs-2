From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions for creating package tests
Date: Sat, 24 Apr 2021 19:21:23 +0000
Message-ID: <120534.rc619698383@nixpkgs.nixlore.dev>
In-Reply-To: <120534.rc619681474@nixpkgs.nixlore.dev>
References: <120534@nixpkgs.nixlore.dev> <120534.rc619681474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534#discussion_r619698383
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -512,3 +512,73 @@ If you do need to do create this sort of patch file, one way to do so is with gi
> [...]
> +
> +Nix package tests are a lightweight alternative to [NixOS module tests](https://nixos.org/manual/nixos/stable/#sec-nixos-tests). They can be used to create simple integration tests for packages while the module tests are used to test services or programs with a graphical user interface on a NixOS VM. Unittests that are included in the source code of a package should be executed in the `checkPhase`.
> +
> +### Writing package tests {#ssec-package-tests-writing}
> +
> +This is an example using the `phoronix-test-suite` package with the current best practices.
> +
> +Add the tests in `passthru.tests` to the package definition like this:

I rember the first time I saw `passthru`, I went like: "?!?!!?!? (It's not even an english word)"

Maybe one small phrase to introduce that concept here would be in order

> By convention, we use the `passthru` attribute which allows us to store arbitrary data, ...

(If that makes sense)
