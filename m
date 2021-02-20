From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.twinkly-client: init at 0.0.2
Date: Sat, 20 Feb 2021 14:41:31 +0000
Message-ID: <113785.rc579665509@nixpkgs.nixlore.dev>
In-Reply-To: <113785.patch.20cd1e1ffb23@nixpkgs.nixlore.dev>
References: <113785@nixpkgs.nixlore.dev> <113785.patch.20cd1e1ffb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113785#discussion_r579665509
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twinkly-client/default.nix b/pkgs/development/python-modules/twinkly-client/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "16jbm4ya4yk2nfswza1kpgks70rmy5lpsv9dv3hdjdnr1j44hr3i";
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp ];
> +
> +  # Projec has no tests

Typo
