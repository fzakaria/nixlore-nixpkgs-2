From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.troposphere: init at 4.1.0
Date: Sat, 19 Nov 2022 23:57:07 +0000
Message-ID: <201803.rc1027161343@nixpkgs.nixlore.dev>
In-Reply-To: <201803.rc1027146721@nixpkgs.nixlore.dev>
References: <201803@nixpkgs.nixlore.dev> <201803.rc1027146721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201803#discussion_r1027161343
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/troposphere/default.nix b/pkgs/development/python-modules/troposphere/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  passthru.optional-dependencies = {
> +    policy = [ awacs ];
> +  };
> +
> +  # https://github.com/cloudtools/troposphere/blob/4.1.0/Makefile#L87-L88
> +  checkPhase = "python setup.py test";

Yes, that works too, I just updated it
