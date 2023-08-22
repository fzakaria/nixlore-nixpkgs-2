From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Tue, 22 Aug 2023 14:33:18 +0000
Message-ID: <250398.rc1301745798@nixpkgs.nixlore.dev>
In-Reply-To: <250398.rc1301159258@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev> <250398.rc1301159258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#discussion_r1301745798
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
> @@ -36,14 +43,48 @@ buildPythonPackage rec {
> [...]
> +    sphinx-inline-tabs
> +    sphinxcontrib-towncrier
> +    myst-parser
> +  ];
> +
> +  sphinxBuilders = [
> +    "man"
> +  ];

Indeed.
