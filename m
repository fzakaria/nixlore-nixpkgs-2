From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pkg-about: init at 1.0.8
Date: Wed, 16 Aug 2023 14:43:53 +0000
Message-ID: <249527.rc1296026990@nixpkgs.nixlore.dev>
In-Reply-To: <249527.patch.b0e96863dc12@nixpkgs.nixlore.dev>
References: <249527@nixpkgs.nixlore.dev> <249527.patch.b0e96863dc12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249527#discussion_r1296026990
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pkg-about/default.nix b/pkgs/development/python-modules/pkg-about/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  disabled = pythonOlder "3.7";
> +
> +  format = "pyproject";
> +  src = fetchPypi {
> +    pname = "pkg_about";
> +    inherit version;
> +    extension = "zip";
> +    sha256 = "mb43XbKypgilagXLW33kP8wXxioNsfLtl6AEnOI1WlA=";

SRI hashes are preferred nowadays.
