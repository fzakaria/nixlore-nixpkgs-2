From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 14:25:05 +0000
Message-ID: <239636.rc1248860288@nixpkgs.nixlore.dev>
In-Reply-To: <239636.patch.538b3d1b3c12@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.patch.538b3d1b3c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248860288
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -629,6 +629,22 @@ def _postprocess(self, infile: Path, outfile: Path, tokens: Sequence[Token]) ->
> [...]
> +                self._xref_targets[k] = XrefTarget(
> +                    t.id,
> +                    t.title_html,
> +                    t.toc_html,
> +                    t.title,
> +                    t.path,
> +                    t.drop_fragment,
> +                    True

Is it possible to used kwarg here so it is obvious what this is?
