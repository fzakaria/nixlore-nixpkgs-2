From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rsskey: init at 0.2.0
Date: Sat, 13 Aug 2022 00:35:41 +0000
Message-ID: <185118.rc944974688@nixpkgs.nixlore.dev>
In-Reply-To: <185118.patch.d0e1ddccb7e9@nixpkgs.nixlore.dev>
References: <185118@nixpkgs.nixlore.dev> <185118.patch.d0e1ddccb7e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185118#discussion_r944974688
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsskey/default.nix b/pkgs/development/python-modules/rsskey/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  format = "flit";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-QedLuwd0ES2LWhZ72Cjh3+ZZ7HbRyNsyLN9lNFbY5dQ=";
> +  };
> +
> +  propagatedBuildInputs = [ feedparser httpx loca markdownify trio ];

I'd split this over multiple lines
