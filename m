From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 15:34:58 +0000
Message-ID: <239636.rc1248874464@nixpkgs.nixlore.dev>
In-Reply-To: <239636.rc1248874036@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.rc1248874036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248874464
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -237,6 +237,7 @@ class HTMLParameters(NamedTuple):
>      scripts: Sequence[str]
>      toc_depth: int
>      chunk_toc_depth: int
> +    section_toc_depth: int

thesee mirror the docbook-xsl parameter names, both here and on the command line. not sure changing it would do much good, but we could definitely add comments explaining what they do?
