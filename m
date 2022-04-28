From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 2.1.1 -> 3.0.2
Date: Thu, 28 Apr 2022 21:39:20 +0000
Message-ID: <170756.rc861329975@nixpkgs.nixlore.dev>
In-Reply-To: <170756.rc861302857@nixpkgs.nixlore.dev>
References: <170756@nixpkgs.nixlore.dev> <170756.rc861302857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170756#discussion_r861329975
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipython-sql/default.nix b/pkgs/development/python-modules/ipython-sql/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    # setup.py reads this but it's not shipped with the PyPI package
> +    touch NEWS.rst
> +  '';
> +
> +  # tests aren't shipped with the PyPI package and there's no 0.4.0 tag in the
> +  # repo
> +  doCheck = false;
> +

I commented above on why fetching from GitHub isn't possible: there's no 0.4.0 tag.
