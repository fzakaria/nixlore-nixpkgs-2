From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add albumentations, qudida, grad-cam, and ttach
Date: Sat, 23 Apr 2022 02:44:06 +0000
Message-ID: <165715.rc856825843@nixpkgs.nixlore.dev>
In-Reply-To: <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
References: <165715@nixpkgs.nixlore.dev> <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165715#discussion_r856825843
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttach/default.nix b/pkgs/development/python-modules/ttach/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "ttach";
> +  version = "0.0.3";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "EgxN2IH+sOnI3WOxVPJlWJHD4gaJtoqU0WK/1VV7y0g=";
> +  };
> +  checkInputs = [ pytest pytorch ];

Also note that there are no tests in the PyPI dist so it'd be best to either disable tests (with a comment) or build from GitHub.
