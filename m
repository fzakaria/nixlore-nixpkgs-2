From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: document nixpkgs-fmt rules
Date: Mon, 03 May 2021 15:22:27 +0000
Message-ID: <121306.rc625163846@nixpkgs.nixlore.dev>
In-Reply-To: <121306.patch.312958240344@nixpkgs.nixlore.dev>
References: <121306@nixpkgs.nixlore.dev> <121306.patch.312958240344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121306#discussion_r625163846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -171,7 +285,7 @@
>  
>  - Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.
>  
> -- The top-level `lib` must be used in the master and 21.05 branch over its alias `stdenv.lib` as it now causes evaluation errors when aliases are disabled which is the case for ofborg.
> +- The top-level `lib` must be used in the master and 21.05 branches over its alias `stdenv.lib` as it now causes evaluation errors when aliases are disabled (which is the case for the `ofborg` GitHub bot).

```suggestion
- The top-level `lib` must be used in the master and 21.05 release branche over its alias `stdenv.lib` as it now causes evaluation errors when aliases are disabled (which is the case for the `ofborg` bot).
```
