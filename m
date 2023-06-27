From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Tue, 27 Jun 2023 21:10:55 +0000
Message-ID: <240183.rc1244364467@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.dc172aee9bd9@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.dc172aee9bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1244364467
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tskit/default.nix b/pkgs/development/python-modules/tskit/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "tskit";
> +  version = "0.5.5";
> +  format = "pyproject";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "a618414c01c03e50679b34a22e63d80cc83532e8bce4d65a7278b75ae60073a7";

same here
