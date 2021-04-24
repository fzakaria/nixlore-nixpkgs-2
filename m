From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions for creating package tests
Date: Sat, 24 Apr 2021 16:26:30 +0000
Message-ID: <120534.rc619679467@nixpkgs.nixlore.dev>
In-Reply-To: <120534.patch.c357fbeb5176@nixpkgs.nixlore.dev>
References: <120534@nixpkgs.nixlore.dev> <120534.patch.c357fbeb5176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534#discussion_r619679467
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -512,3 +512,73 @@ If you do need to do create this sort of patch file, one way to do so is with gi
> [...]
> +You can run these tests with:
> +
> +```ShellSession
> +$ cd path/to/nixpkgs
> +$ nix-build -A phoronix-test-suite.tests
> +```
> +
> +### Examples of package tests

```suggestion
### Examples of package tests {#ssec-package-tests-examples}
```
