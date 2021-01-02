From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyarlo: init at 0.2.4
Date: Sat, 02 Jan 2021 18:04:13 +0000
Message-ID: <108236.rc550905602@nixpkgs.nixlore.dev>
In-Reply-To: <108236.patch.457567e5c221@nixpkgs.nixlore.dev>
References: <108236@nixpkgs.nixlore.dev> <108236.patch.457567e5c221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108236#discussion_r550905602
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarlo/default.nix b/pkgs/development/python-modules/pyarlo/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +    sseclient-py
> +  ];
> +
> +  # tests are not present in the PyPI source

That's a good enough reason to fetch from GitHub instead. It gives us more confidence that the packaging actually works, especially when we need to do some patching, or the package gets automatically updated by e.g. @r-ryantm.
