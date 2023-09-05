From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wikitextparser: init at 0.54.0
Date: Tue, 05 Sep 2023 08:45:07 +0000
Message-ID: <253303.rc1315579117@nixpkgs.nixlore.dev>
In-Reply-To: <253303.patch.a391e9469ae9@nixpkgs.nixlore.dev>
References: <253303@nixpkgs.nixlore.dev> <253303.patch.a391e9469ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253303#discussion_r1315579117
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wikitextparser/default.nix b/pkgs/development/python-modules/wikitextparser/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "wikitextparser" ];
> +
> +  meta = {
> +    homepage = "https://github.com/5j9/wikitextparser";
> +    description = ''

I think this sentence is a bit long for description.

How about citing "A simple parsing tool for MediaWiki's wikitext markup"?
https://github.com/5j9/wikitextparser/blob/9052785262daa333404e302c5f601729d45525ac/pyproject.toml#L12
