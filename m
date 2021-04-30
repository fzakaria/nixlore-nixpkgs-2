From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: clarify pname in package naming
Date: Fri, 30 Apr 2021 14:05:30 +0000
Message-ID: <121249.rc623904020@nixpkgs.nixlore.dev>
In-Reply-To: <121249.patch.5e67b66d60cd@nixpkgs.nixlore.dev>
References: <121249@nixpkgs.nixlore.dev> <121249.patch.5e67b66d60cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121249#discussion_r623904020
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -179,23 +179,23 @@ The key words _must_, _must not_, _required_, _shall_, _shall not_, _should_, _s
>  
>  In Nixpkgs, there are generally three different names associated with a package:
>  
> -- The `name` attribute of the derivation (excluding the version part). This is what most users see, in particular when using `nix-env`.
> +- The `name` (excluding the version part) or `pname` attribute of the derivation. This is what most users see, in particular when using `nix-env`.

Maybe it is time to use just `pname` here (with mention of `name` in this first use).
