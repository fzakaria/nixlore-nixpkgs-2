From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/trivial-builders: improvements
Date: Thu, 17 Aug 2023 13:09:04 +0000
Message-ID: <249721.rc1297198911@nixpkgs.nixlore.dev>
In-Reply-To: <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
References: <249721@nixpkgs.nixlore.dev> <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249721#discussion_r1297198911
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -1,14 +1,29 @@
> -# Trivial builders {#chap-trivial-builders}
> +# Trivial Builders {#chap-trivial-builders}
>  
> -Nixpkgs provides a couple of functions that help with building derivations. The most important one, `stdenv.mkDerivation`, has already been documented above. The following functions wrap `stdenv.mkDerivation`, making it easier to use in certain cases.
> +Nixpkgs provides a variety of functions that help with building derivations.
> +The most important of these, `stdenv.mkDerivation`, has already been documented above.
> +The following functions wrap `stdenv.mkDerivation`, making it easier to use in certain cases.

```suggestion
The following functions wrap [`stdenv.mkDerivation`](link), making it easier to use in certain cases.
```
