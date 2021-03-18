From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mplfinance: init at 0.12.7a7
Date: Thu, 18 Mar 2021 11:01:36 +0000
Message-ID: <116728.rc596752275@nixpkgs.nixlore.dev>
In-Reply-To: <116728.patch.73d48a13bde0@nixpkgs.nixlore.dev>
References: <116728@nixpkgs.nixlore.dev> <116728.patch.73d48a13bde0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116728#discussion_r596752275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mplfinance/default.nix b/pkgs/development/python-modules/mplfinance/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "mplfinance";
> +  version = "0.12.7a7";
> +
> +  propagatedBuildInputs = [ matplotlib pandas ];
> +  checkInputs = [ pytest tox ];
> +
> +  src = fetchPypi {

Usually src comes before inputs.
