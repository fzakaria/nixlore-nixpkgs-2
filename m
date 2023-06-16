From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/doc: dedocbookify
Date: Fri, 16 Jun 2023 11:55:04 +0000
Message-ID: <237557.rc1232151889@nixpkgs.nixlore.dev>
In-Reply-To: <237557.patch.6fcb6eee774e@nixpkgs.nixlore.dev>
References: <237557@nixpkgs.nixlore.dev> <237557.patch.6fcb6eee774e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237557#discussion_r1232151889
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -222,38 +216,23 @@ in rec {
> [...]
> +      ${prepareManualFromMD}
> +
> +      # TODO generator is set like this because the docbook/md manual compare workflow will
> +      # trigger if it's different
> +      nixos-render-docs -j $NIX_BUILD_CORES manual html \
> +        --manpage-urls ${manpageUrls} \
> +        --revision ${lib.escapeShellArg revision} \
> +        --generator "DocBook XSL Stylesheets V${docbook_xsl_ns.version}" \

This and the comment no longer relevant? **Edit:** Never mind, resolved later.
