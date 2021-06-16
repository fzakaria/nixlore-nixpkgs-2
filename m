From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clarifying edits to cross-compilation docs
Date: Wed, 16 Jun 2021 17:47:16 +0000
Message-ID: <127115.rc652913780@nixpkgs.nixlore.dev>
In-Reply-To: <127115.patch.1fdac5afd2d1@nixpkgs.nixlore.dev>
References: <127115@nixpkgs.nixlore.dev> <127115.patch.1fdac5afd2d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127115#discussion_r652913780
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -2,15 +2,22 @@
> [...]
>  
> -Nixpkgs follows the [conventions of GNU autoconf](https://gcc.gnu.org/onlinedocs/gccint/Configure-Terms.html). We distinguish between 3 types of platforms when building a derivation: _build_, _host_, and _target_. In summary, _build_ is the platform on which a package is being built, _host_ is the platform on which it will run. The third attribute, _target_, is relevant only for certain specific compilers and build tools.
> +Nixpkgs follows the [conventions of GNU autoconf](https://gcc.gnu.org/onlinedocs/gccint/Configure-Terms.html). We distinguish between 3 types of platforms when building a derivation: _build_, _host_, and _target_. In summary, _build_ is the platform on which a package is being built, _host_ is the platform on which it will run. The third attribute, _target_, is relevant only for certain specific compilers and build tools. Using this terminology, we can summarize the different types of compilation as follows:
> +
> +| Type of compilation        | Condition               |
> +|----------------------------|-------------------------|
> +| native compilation         | build == host == target |
> +| cross-compilation          | build /= host /= target |

I think cross-compilation and canadian cross-compilation are different here, not?
