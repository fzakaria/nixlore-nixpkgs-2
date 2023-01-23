From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/make-options-doc: replace xslt with python where possible, remove olinkdb
Date: Mon, 23 Jan 2023 19:13:32 +0000
Message-ID: <212289.rc1084447483@nixpkgs.nixlore.dev>
In-Reply-To: <212289.patch.aab48146a2bc@nixpkgs.nixlore.dev>
References: <212289@nixpkgs.nixlore.dev> <212289.patch.aab48146a2bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212289#discussion_r1084447483
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -172,20 +147,46 @@ in rec {
> [...]
> +          };
> +        in [
> +          markdown-it-py
> +          mdit-py-plugins
> +        ]))
> +    ];
> +  } ''
> +    optionsXML=options.xml

Let's just remove the variable
