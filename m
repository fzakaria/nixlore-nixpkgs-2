From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cachier: init at 2.2.1
Date: Sat, 09 Sep 2023 17:20:15 +0000
Message-ID: <254252.rc1320612488@nixpkgs.nixlore.dev>
In-Reply-To: <254252.patch.0996a248c55e@nixpkgs.nixlore.dev>
References: <254252@nixpkgs.nixlore.dev> <254252.patch.0996a248c55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254252#discussion_r1320612488
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cachier/default.nix b/pkgs/development/python-modules/cachier/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-nm98LT87Z7yErKvIqMp93OEX9TDojqqtItgryHgSQJQ=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools

Why is setuptools propagated?
