From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions for creating package tests
Date: Sat, 24 Apr 2021 15:17:55 +0000
Message-ID: <120534.rc619672297@nixpkgs.nixlore.dev>
In-Reply-To: <120534.r644041641@nixpkgs.nixlore.dev>
References: <120534@nixpkgs.nixlore.dev> <120534.r644041641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534#discussion_r619672297
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -83,6 +83,62 @@ If a security fix applies to both master and a stable release then, similar to r
> [...]
> +
> +Nix package tests are a lightweight alternative to NixOS module tests. They can be used to create simple integration tests for packages while the module tests are used to test services or programs with a graphical user interface on a NixOS VM.
> +
> +This is an example using the `phoronix-test-suite` package with the current best practice.
> +
> +Add this to the package definition:
> +
> +```

Please include the syntax language

```suggestion
```nix
```
