From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openaiauth: init at 0.3.2
Date: Tue, 28 Feb 2023 17:54:52 +0000
Message-ID: <217725.rc1120535057@nixpkgs.nixlore.dev>
In-Reply-To: <217725.patch.6a1da3b21ac5@nixpkgs.nixlore.dev>
References: <217725@nixpkgs.nixlore.dev> <217725.patch.6a1da3b21ac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217725#discussion_r1120535057
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openaiauth/default.nix b/pkgs/development/python-modules/openaiauth/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "CPcBgGvxRO677EdPI3lNtJXkCW7el6N6N2GeaDo5ApU=";
> +  };
> +
> +  buildInputs = [ python3.pkgs.setuptools ];
> +
> +  propagatedBuildInputs = [ python3.pkgs.requests ];

Just `request` and add to the argset above.
