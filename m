From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Tue, 04 May 2021 06:49:38 +0000
Message-ID: <121648.rc625544382@nixpkgs.nixlore.dev>
In-Reply-To: <121648.patch.43c68b0aa17d@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev> <121648.patch.43c68b0aa17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#discussion_r625544382
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-regressions/default.nix b/pkgs/development/python-modules/pytest-regressions/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "2.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "15a71f77cb266dd4ca94331abe4c339ad056b2b2175e47442711c98cf6d65716";
> +  };
> +  patches = [
> +    # Make pytest-regressions compatible with NumPy 1.20.

It helps other maintainers if the there is a statement that the change will be part of the next release.
