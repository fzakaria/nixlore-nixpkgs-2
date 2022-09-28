From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ehtim: init at 1.2.4
Date: Wed, 28 Sep 2022 22:30:58 +0000
Message-ID: <193259.rc982912565@nixpkgs.nixlore.dev>
In-Reply-To: <193259.patch.fd12c0545782@nixpkgs.nixlore.dev>
References: <193259@nixpkgs.nixlore.dev> <193259.patch.fd12c0545782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193259#discussion_r982912565
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ehtim/default.nix b/pkgs/development/python-modules/ehtim/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +  patches = [ ./silence.patch ];
> +
> +  propagatedBuildInputs = [
> +    numpy scipy astropy matplotlib ephem h5py pandas requests future
> +  ];
> +
> +  doCheck = false;

Why is the check phase disabled?
