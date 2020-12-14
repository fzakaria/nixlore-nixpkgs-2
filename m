From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] DocBook -> CommonMark
Date: Mon, 14 Dec 2020 10:26:57 +0000
Message-ID: <106845.rc542273840@nixpkgs.nixlore.dev>
In-Reply-To: <106845.patch.23d578477077@nixpkgs.nixlore.dev>
References: <106845@nixpkgs.nixlore.dev> <106845.patch.23d578477077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106845#discussion_r542273840
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/mkshell.section.md b/doc/builders/special/mkshell.section.md
> @@ -0,0 +1,15 @@
> +# pkgs.mkShell {#sec-pkgs-mkShell}
> +
> +`pkgs.mkShell` is a special kind of derivation that is only useful when using it combined with `nix-shell`. It will in fact fail to instantiate when invoked with `nix-build`.
> +
> +# Usage {#sec-pkgs-mkShell-usage}

You cannot have two top-level headings of the same level, each file can contain only a single top-level section.

```suggestion
## Usage {#sec-pkgs-mkShell-usage}
```
