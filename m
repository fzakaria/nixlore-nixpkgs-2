From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.promnesia: init at 1.1.20230129
Date: Wed, 08 Feb 2023 02:01:52 +0000
Message-ID: <215228.rc1099556726@nixpkgs.nixlore.dev>
In-Reply-To: <215228.patch.31a85cd99058@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev> <215228.patch.31a85cd99058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228#discussion_r1099556726
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/HPI/default.nix b/pkgs/development/python-modules/HPI/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    logzero
> +    lxml
> +    more-itertools
> +    mypy
> +    orjson
> +    pandas
> +    pytz
> +  ];

Optional dependencies should go into `passthru.optional-dependencies.<extraName>`.

https://github.com/karlicoss/HPI/blob/master/setup.py#L56-L62
