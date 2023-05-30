From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 30 May 2023 21:41:39 +0000
Message-ID: <234651.rc1210851538@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1210851538
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/builders.chapter.md b/doc/builders/builders.chapter.md
> @@ -0,0 +1,42 @@
> +# The builders {#chap-builders}
> +
> +A Builder, in the context of Nixpkgs, are functions that produces derivations. (Don't confuse it with the `builder` input argument of function `derivation`, which refers to the path to the executable that builds the derivation.) Such function is usually designed to follow a specific workflow, so that one can produce a package by specifying a few options instead of messing up with the `derivation` function.
> +
> +`stdenv.mkDerivation` is the most widely used builder, which is also the base of many other builders. It defaults to a workflow based on C and Makefile, but offers various options to customize parts of the builds. It's usage is See [](#sec-using-stdenv) for its usage in detail.

````suggestion
[`stdenv.mkDerivation`](#part-stdenv) is the most widely used builder, and serves as a basis for many other builders.
In addition, it offers various options to customize parts of the builds.
````

We're linking to the thing where it says all of this in more detail, no need to repeat it here.
