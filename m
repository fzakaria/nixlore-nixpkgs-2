From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tsfresh: init at 0.17.0
Date: Wed, 27 Jan 2021 17:06:33 +0000
Message-ID: <102455.rc565480744@nixpkgs.nixlore.dev>
In-Reply-To: <102455.rc524540316@nixpkgs.nixlore.dev>
References: <102455@nixpkgs.nixlore.dev> <102455.rc524540316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102455#discussion_r565480744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +    pytestcov
> +    pytest_xdist
> +  ];
> +
> +  # Tries to access the network
> +  pytestFlagsArray = [

In the next staging merge it will be.
