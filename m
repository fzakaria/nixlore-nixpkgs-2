From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gourmand: init at 1.0.0, +dependency
Date: Thu, 17 Nov 2022 22:17:54 +0000
Message-ID: <151923.rc1025788584@nixpkgs.nixlore.dev>
In-Reply-To: <151923.rc962964268@nixpkgs.nixlore.dev>
References: <151923@nixpkgs.nixlore.dev> <151923.rc962964268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151923#discussion_r1025788584
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ebooklib/default.nix b/pkgs/development/python-modules/ebooklib/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "EbookLib";
> +    sha256 = "sha256-/iPiLCgFAZbGjbPnsTsle/OUJtknyzlcbyzBOsETJ/E=";
> +  };
> +
> +  propagatedBuildInputs = [ lxml six ];
> +

The package seems to have no tests at all, so the pytest hook wouldn't really help. Added the import check, though.
