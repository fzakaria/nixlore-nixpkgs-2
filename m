From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: document nixpkgs-fmt rules
Date: Mon, 03 May 2021 15:24:56 +0000
Message-ID: <121306.rc625165604@nixpkgs.nixlore.dev>
In-Reply-To: <121306.patch.312958240344@nixpkgs.nixlore.dev>
References: <121306@nixpkgs.nixlore.dev> <121306.patch.312958240344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121306#discussion_r625165604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -2,12 +2,59 @@
> [...]
> -- Use 2 spaces of indentation per indentation level in Nix expressions, 4 spaces in shell scripts.
> +The key words _must_, _must not_, _required_, _shall_, _shall not_, _should_, _should not_, _recommended_, _may_, and _optional_ in this section are to be interpreted as described in [RFC 2119](https://tools.ietf.org/html/rfc2119). Only _emphasized_ words are to be interpreted in this way.
> +
> +The nixpkgs repository is formatted with [nixpkgs-fmt](https://github.com/nix-community/nixpkgs-fmt/).
> +
> +A non-exhaustive list of formatting rules follows. When in doubt, the tool is authoritative.
> +
> +- Use 2 spaces of indentation in Nix expressions, 4 spaces in shell scripts.

```suggestion
- Use 2 spaces of indentation in Nix files and 4 spaces in shell scripts.
```
