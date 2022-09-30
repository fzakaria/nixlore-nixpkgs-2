From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ehtim: init at 1.2.4
Date: Fri, 30 Sep 2022 06:25:00 +0000
Message-ID: <193259.rc984247734@nixpkgs.nixlore.dev>
In-Reply-To: <193259.rc982912565@nixpkgs.nixlore.dev>
References: <193259@nixpkgs.nixlore.dev> <193259.rc982912565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193259#discussion_r984247734
X-GitHub-Login: phiadaarr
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

Done.
