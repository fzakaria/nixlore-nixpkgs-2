From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 31 Oct 2023 17:15:58 +0000
Message-ID: <234651.rc1377926719@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1210849842@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1210849842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1377926719
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/builders.chapter.md b/doc/builders/builders.chapter.md
> @@ -0,0 +1,42 @@
> +# The builders {#chap-builders}
> +
> +A Builder, in the context of Nixpkgs, are functions that produces derivations. (Don't confuse it with the `builder` input argument of function `derivation`, which refers to the path to the executable that builds the derivation.) Such function is usually designed to follow a specific workflow, so that one can produce a package by specifying a few options instead of messing up with the `derivation` function.

Did we ever have a user be confused about these being called builders? I at least haven't, and I don't think we should be even spending time discussing this unless there are users confused about it.
