From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Sun, 27 Mar 2022 14:30:00 +0000
Message-ID: <165871.rc835915970@nixpkgs.nixlore.dev>
In-Reply-To: <165871.patch.441eaf829267@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.patch.441eaf829267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r835915970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqldb/default.nix b/pkgs/development/python-modules/pyqldb/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-Xr170hASJ3O+fbkCq4Ay/m42iSueNTVOG1u9CYeSfvI=";
> +  };
> +
> +  propagatedBuildInputs = [ boto3 ion-python ionhash ];
> +
> +  # No tests in PyPI tarball

but in GitHub https://github.com/awslabs/amazon-qldb-driver-python/tree/master/tests, please fetch from there and add a pythonImportsCheck.
