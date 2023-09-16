From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.dns-lexicon: init at 3.14.1 and add aviallon to maintainers
Date: Sat, 16 Sep 2023 00:16:19 +0000
Message-ID: <255084.rc1327873955@nixpkgs.nixlore.dev>
In-Reply-To: <255084.patch.a6d734cd8a2b@nixpkgs.nixlore.dev>
References: <255084@nixpkgs.nixlore.dev> <255084.patch.a6d734cd8a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255084#discussion_r1327873955
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dns-lexicon/default.nix b/pkgs/development/python-modules/dns-lexicon/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    beautifulsoup4
> +    cryptography
> +    importlib-metadata
> +    pyyaml
> +    requests
> +    tldextract
> +  ];
> +

How about adding the passthru.optional-dependencies?
https://github.com/AnalogJ/lexicon/blob/f06c69039a4e08cc576817e214d014307922969f/pyproject.toml#L54

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-add-optional-dependencies-python-optional-dependencies
