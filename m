From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.apcaccess: init at 0.0.13
Date: Wed, 20 Oct 2021 18:46:28 +0000
Message-ID: <142330.rc733054180@nixpkgs.nixlore.dev>
In-Reply-To: <142330.rc732651832@nixpkgs.nixlore.dev>
References: <142330@nixpkgs.nixlore.dev> <142330.rc732651832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142330#discussion_r733054180
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apcaccess/default.nix b/pkgs/development/python-modules/apcaccess/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0.0.13";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "cc87998c86029eb6d0e8b2cbf79f7d32022de82e1dbf4e9fdfcaa16cd92ea330";
> +  };
> +
> +  checkInputs = [ pytest-runner pytest ];

14 tests are passing now, thank you!
