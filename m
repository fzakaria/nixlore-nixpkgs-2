From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Thu, 15 Apr 2021 19:12:44 +0000
Message-ID: <119555.rc614327491@nixpkgs.nixlore.dev>
In-Reply-To: <119555.rc614323618@nixpkgs.nixlore.dev>
References: <119555@nixpkgs.nixlore.dev> <119555.rc614323618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119555#discussion_r614327491
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/homeconnect/default.nix b/pkgs/development/python-modules/homeconnect/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +    requests_oauthlib
> +  ];
> +
> +  doCheck = true;

There are no tests for that package, so disabling `doCheck` is the way to go. Can we fetch the package from PyPi then?
