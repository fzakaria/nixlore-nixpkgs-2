From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add section about new lines in mkDerivation
Date: Wed, 20 Apr 2022 10:52:08 +0000
Message-ID: <156713.rc853997888@nixpkgs.nixlore.dev>
In-Reply-To: <156713.patch.99b6049047dc@nixpkgs.nixlore.dev>
References: <156713@nixpkgs.nixlore.dev> <156713.patch.99b6049047dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156713#discussion_r853997888
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -169,6 +169,55 @@
>    })
>    ```
>  
> +- Between first level not string-like variables in `mkDerivation` like `buildInputs`, `patches` or `meta` should be an empty line to make the code less cramped and more clear:

What are "not string-like" variables? What are "string-like" variables? Maybe call it "compound attributes" (because in a pure language we don't even have variables)?

I disagree on any kind of rationale for formatting decisions, because this will by nature of being an aesthetic judgment always be subject to bikeshedding. You motivate establishing code styling rules with preempting these fruitless discussions. Let's do just that and not offer attack surface.

Maybe:
```suggestion
- Between top-level compound attributes to `mkDerivation`, such as `buildInputs`, `patches` or `meta`, there should be an empty line:
```
