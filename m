From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tellduslive: init at 0.10.11
Date: Fri, 19 Feb 2021 10:23:25 +0000
Message-ID: <112979.rc579079414@nixpkgs.nixlore.dev>
In-Reply-To: <112979.rc575693761@nixpkgs.nixlore.dev>
References: <112979@nixpkgs.nixlore.dev> <112979.rc575693761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112979#discussion_r579079414
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tellduslive/default.nix b/pkgs/development/python-modules/tellduslive/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    requests
> +    requests_oauthlib
> +  ];
> +
> +  # Project has no tests
> +  doCheck = false;
> +  # Install check fails on Python 3.9, RuntimeWarning: 'testtools.run' found in sys.modules
> +  doInstallCheck = !isPy39;

Will work on 3.9 as soon as #112854 lands.
