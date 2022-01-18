From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mongomock: init at 3.23.0
Date: Tue, 18 Jan 2022 18:11:35 +0000
Message-ID: <155419.rc787027045@nixpkgs.nixlore.dev>
In-Reply-To: <155419.rc786335681@nixpkgs.nixlore.dev>
References: <155419@nixpkgs.nixlore.dev> <155419.rc786335681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155419#discussion_r787027045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mongomock/default.nix b/pkgs/development/python-modules/mongomock/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1pdh4pj5n6dsaqy98q40wig5y6imfs1p043cgkaaw8f2hxy5x56r";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +    pbr

That depends on the usage. If pbr is used in the program itself which some openstack things do then it needs to be propagated.
