From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions for creating package tests
Date: Sat, 24 Apr 2021 16:51:07 +0000
Message-ID: <120534.rc619682071@nixpkgs.nixlore.dev>
In-Reply-To: <120534.rc619681474@nixpkgs.nixlore.dev>
References: <120534@nixpkgs.nixlore.dev> <120534.rc619681474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534#discussion_r619682071
X-GitHub-Login: jtojnar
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

Good idea, current level of interlinking in the manual leaves a lot to be desired.

If you just use the anchor name, it will work now and we will migrate it:

```suggestion
Add the tests in [`passthru.tests`](#var-meta-tests) to the package definition like this:
```
