From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openstackclient: init at 1.5
Date: Tue, 07 Sep 2021 14:17:38 +0000
Message-ID: <134282.rc703553843@nixpkgs.nixlore.dev>
In-Reply-To: <134282.patch.044f8295c2bb@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev> <134282.patch.044f8295c2bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282#discussion_r703553843
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstacksdk/default.nix b/pkgs/development/python-modules/openstacksdk/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    netifaces
> +    dogpile_cache
> +    cryptography
> +    importlib-metadata
> +  ];
> +
> +  # Of ~3800 tests, ~10 are flaky. Maybe at some point this will be fixed and we can enable checks
> +  doCheck = false;

Remove this (`doCheck = false;`)
