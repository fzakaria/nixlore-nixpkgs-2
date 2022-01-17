From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pythonfinder: init at 1.2.9
Date: Mon, 17 Jan 2022 15:01:22 +0000
Message-ID: <155378.rc786086797@nixpkgs.nixlore.dev>
In-Reply-To: <155378.rc786085413@nixpkgs.nixlore.dev>
References: <155378@nixpkgs.nixlore.dev> <155378.rc786085413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155378#discussion_r786086797
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonfinder/default.nix b/pkgs/development/python-modules/pythonfinder/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  propagatedBuildInputs = [
> +    attrs
> +    cached-property
> +    click
> +    six
> +    packaging
> +  ]
> +  ++ lib.optionals (pythonOlder "3.5") [ pathlib2 ]

Yep, sorry 😅 I started splitting things out before making this change. Fixing it now.
