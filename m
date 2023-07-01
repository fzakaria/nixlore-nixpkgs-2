From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 15:32:06 +0000
Message-ID: <239636.rc1248874036@nixpkgs.nixlore.dev>
In-Reply-To: <239636.patch.538b3d1b3c12@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.patch.538b3d1b3c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248874036
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -237,6 +237,7 @@ class HTMLParameters(NamedTuple):
>      scripts: Sequence[str]
>      toc_depth: int
>      chunk_toc_depth: int
> +    section_toc_depth: int

I was a bit confused by this, assuming `toc_depth` refers to the current level of nesting but it looks like it is the number of allowed nesting levels that remain. Maybe use name like `toc_max_nesting_depth` or `toc_depth_limit`.
