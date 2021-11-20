From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.nessclient: init at 0.9.16b2
Date: Sat, 20 Nov 2021 12:14:30 +0000
Message-ID: <146359.rc753669291@nixpkgs.nixlore.dev>
In-Reply-To: <146359.rc752087520@nixpkgs.nixlore.dev>
References: <146359@nixpkgs.nixlore.dev> <146359.rc752087520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146359#discussion_r753669291
X-GitHub-Login: fabaff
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

Thanks, tests are now enabled.
