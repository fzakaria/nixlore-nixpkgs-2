From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Thu, 22 Dec 2022 17:00:22 +0000
Message-ID: <108063.rc1055664890@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r1055664890
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/lib-functions-docs-cm.nix b/doc/doc-support/lib-functions-docs-cm.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +    docgen asserts 'Assert functions'
> +    docgen attrsets 'Attrset functions'
> +    docgen strings 'String manipulation functions'
> +    docgen trivial 'Miscellaneous functions'
> +    docgen lists 'List manipulation functions'
> +    docgen debug 'Debugging functions'
> +    docgen options 'NixOS / nixpkgs option handling'

It looks like this is affected by https://github.com/NixOS/nixpkgs/pull/205643
