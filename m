From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cross-compilation.chapter.md: give examples of all depFooBar cases
Date: Mon, 04 Apr 2022 14:58:22 +0000
Message-ID: <166991.rc841839916@nixpkgs.nixlore.dev>
In-Reply-To: <166991.patch.7dbe7487b675@nixpkgs.nixlore.dev>
References: <166991@nixpkgs.nixlore.dev> <166991.patch.7dbe7487b675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166991#discussion_r841839916
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -78,21 +78,46 @@ If both the dependency and depending packages aren't compilers or other machine-
> [...]
> +| build → target  | build                      | target                       |
> +| host → *        | host                       | (none)                       |
> +| host → host     | host                       | host                         |
> +| host → target   | host                       | target                       |
> +| target → *      | target                     | (none)                       |
> +| target → target | target                     | target                       |
> +
> +Let's use `g++` as an example to make this table clearer.  `g++` is a C++ compiler written in C.  Suppose we are building `g++` with a `(build, host, target)` platform triple of `(foo, bar, baz)`.  This means we are using a `foo`-machine to build a copy of `g++` which will run on a `bar`-machine and emit binaries for the `baz`-machine.

I would say "was", because recent versions do use C++!
