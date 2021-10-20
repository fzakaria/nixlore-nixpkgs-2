From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.apcaccess: init at 0.0.13
Date: Wed, 20 Oct 2021 10:53:47 +0000
Message-ID: <142330.rc732651051@nixpkgs.nixlore.dev>
In-Reply-To: <142330.patch.231cfadcd728@nixpkgs.nixlore.dev>
References: <142330@nixpkgs.nixlore.dev> <142330.patch.231cfadcd728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142330#discussion_r732651051
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apcaccess/default.nix b/pkgs/development/python-modules/apcaccess/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "cc87998c86029eb6d0e8b2cbf79f7d32022de82e1dbf4e9fdfcaa16cd92ea330";
> +  };
> +
> +  checkInputs = [ pytest-runner pytest ];
> +
> +  # no tests in pypi archive

Would it be possible to use the GitHub releases? Those tarball would include the [`tests`](https://github.com/flyte/apcaccess/tree/master/tests).
