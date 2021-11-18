From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.nessclient: init at 0.9.16b2
Date: Thu, 18 Nov 2021 10:08:06 +0000
Message-ID: <146359.rc752087520@nixpkgs.nixlore.dev>
In-Reply-To: <146359.patch.6ba4962a1521@nixpkgs.nixlore.dev>
References: <146359@nixpkgs.nixlore.dev> <146359.patch.6ba4962a1521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146359#discussion_r752087520
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nessclient/default.nix b/pkgs/development/python-modules/nessclient/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    justbackoff
> +    click
> +  ];
> +
> +  # Tests are not shipped

https://github.com/nickw444/nessclient/tree/master/nessclient_tests
