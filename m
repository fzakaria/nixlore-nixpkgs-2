From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Fri, 01 Jan 2021 00:17:21 +0000
Message-ID: <108063.rc550710226@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r550710226
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/minimal-manual.nix b/doc/minimal-manual.nix
> @@ -0,0 +1,75 @@
> [...]
> +    rewriteHeader
> +    rewriteAdmonition
> +  ];
> +
> +  sedRewritesPost = joinRewrites rewriteAnchors;
> +
> +  sedCmdPre = "${gnused}/bin/sed -r '${sedRewritesPre}'";
> +  cmarkCmd = "${cmark-gfm}/bin/cmark-gfm --unsafe";

Could you add a comment why unsafe is needed?
