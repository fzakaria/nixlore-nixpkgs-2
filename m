From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.strawberry-graphql: init at 0.125.0
Date: Mon, 15 Aug 2022 16:58:02 +0000
Message-ID: <185838.rc945948034@nixpkgs.nixlore.dev>
In-Reply-To: <185838.rc945636112@nixpkgs.nixlore.dev>
References: <185838@nixpkgs.nixlore.dev> <185838.rc945636112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185838#discussion_r945948034
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports_cached-property/default.nix b/pkgs/development/python-modules/backports_cached-property/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-kwb57tbsVf0Vas5rwQlOLIb65fsr8HtqnAB0XGVudd0=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools setuptools-scm wheel
> +  ];

Updated PR.
