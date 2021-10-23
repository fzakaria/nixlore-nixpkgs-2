From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add $SUBSTITUTE_ERROR to error on missing substitute
Date: Sat, 23 Oct 2021 19:46:37 +0000
Message-ID: <127385.rc735007202@nixpkgs.nixlore.dev>
In-Reply-To: <127385.patch.7d6507bbacfe@nixpkgs.nixlore.dev>
References: <127385@nixpkgs.nixlore.dev> <127385.patch.7d6507bbacfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127385#discussion_r735007202
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -817,6 +817,8 @@ substitute ./foo.in ./foo.out \
>      --subst-var someVar
>  ```
>  
> +For debugging purposes the environment variable ``SUBSTITUTE_ERROR`` can be set to anything which aborts incase a none match was encountered.

```diff
+For debugging purposes the environment variable ``SUBSTITUTE_ERROR`` can be set to anything that aborts in case no match was found.
```
