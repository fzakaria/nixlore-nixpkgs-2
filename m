From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/builders/packages/xorg: Convert to CommonMark.
Date: Tue, 01 Dec 2020 05:37:11 +0000
Message-ID: <105481.rc533084101@nixpkgs.nixlore.dev>
In-Reply-To: <105481.patch.874e3587eef7@nixpkgs.nixlore.dev>
References: <105481@nixpkgs.nixlore.dev> <105481.patch.874e3587eef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105481#discussion_r533084101
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/xorg.section.md b/doc/builders/packages/xorg.section.md
> @@ -0,0 +1,34 @@
> [...]
> +
> +The upstream release process for [X11R7.8](https://x.org/wiki/Releases/7.8/) does not include a planned katamari. Instead, each component of X.org is released as its own tarball. We maintain `pkgs/servers/x11/xorg/tarballs.list` as a list of tarballs for each individual package. This list includes X.org core libraries and protocol descriptions, extra newer X11 interface libraries, like `xorg.libxcb`, and classic utilities which are largely unused but still available if needed, like `xorg.imake`.
> +
> +## Generating Nix Expressions
> +
> +The generator is invoked as follows:
> +
> +```sh

```suggestion
```ShellSession
```
