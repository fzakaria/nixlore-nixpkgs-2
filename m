From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bottombar: init at 1.0
Date: Wed, 28 Jun 2023 14:43:46 +0000
Message-ID: <240337.rc1245343176@nixpkgs.nixlore.dev>
In-Reply-To: <240337.rc1245319163@nixpkgs.nixlore.dev>
References: <240337@nixpkgs.nixlore.dev> <240337.rc1245319163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240337#discussion_r1245343176
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bottombar/default.nix b/pkgs/development/python-modules/bottombar/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    flit-core
> +  ];
> +
> +  # The package only has some "interactive" tests where a user must check for
> +  # the correct output and hit enter after every check

i see
