From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-datareader: init at 0.9.0
Date: Mon, 02 Nov 2020 10:15:16 +0000
Message-ID: <102458.rc515868101@nixpkgs.nixlore.dev>
In-Reply-To: <102458.patch.14944b130643@nixpkgs.nixlore.dev>
References: <102458@nixpkgs.nixlore.dev> <102458.patch.14944b130643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102458#discussion_r515868101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-datareader/default.nix b/pkgs/development/python-modules/pandas-datareader/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "b2cbc1e16a6ab9ff1ed167ae2ea92839beab9a20823bd00bdfb78155fa04f891";
> +  };
> +
> +  # Tests are trying to load data over the network
> +  doCheck = false;

Can we do an importCheck instead?
