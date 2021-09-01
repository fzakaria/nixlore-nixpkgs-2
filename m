From: "braaandon" <braaandon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rstcheck: init at 3.3.1
Date: Wed, 01 Sep 2021 13:11:21 +0000
Message-ID: <136209.rc700197686@nixpkgs.nixlore.dev>
In-Reply-To: <136209.rc699733526@nixpkgs.nixlore.dev>
References: <136209@nixpkgs.nixlore.dev> <136209.rc699733526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136209#discussion_r700197686
X-GitHub-Login: braaandon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "3.3.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "92c4f79256a54270e0402ba16a2f92d0b3c15c8f4410cb9c57127067c215741f";
> +  };
> +
> +  doCheck = false;

The test isn't bundled in the PyPi tarball, we would have to pull the module from the GitHub repository to execute the tests afaik.
