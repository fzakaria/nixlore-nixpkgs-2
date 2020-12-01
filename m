From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: TeX Live to CommonMark
Date: Tue, 01 Dec 2020 05:51:10 +0000
Message-ID: <105270.rc533088232@nixpkgs.nixlore.dev>
In-Reply-To: <105270.patch.52bac64c890a@nixpkgs.nixlore.dev>
References: <105270@nixpkgs.nixlore.dev> <105270.patch.52bac64c890a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105270#discussion_r533088232
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -0,0 +1,131 @@
> [...]
> +- For basic usage just pull `texlive.combined.scheme-basic` for an environment with basic LaTeX support.
> +- It typically won't work to use separately installed packages together. Instead, you can build a custom set of packages like this:
> +
> +```nix
> +texlive.combine {
> +  inherit (texlive) scheme-small collection-langkorean algorithms cm-super;
> +}
> +```

This needs to be indented (two spaces) so that it belongs into the list item.
