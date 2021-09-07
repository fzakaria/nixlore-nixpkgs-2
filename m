From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openstackclient: init at 1.5
Date: Tue, 07 Sep 2021 13:35:11 +0000
Message-ID: <134282.rc703515997@nixpkgs.nixlore.dev>
In-Reply-To: <134282.patch.50fdfad362c5@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev> <134282.patch.50fdfad362c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282#discussion_r703515997
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keystoneauth1/default.nix b/pkgs/development/python-modules/keystoneauth1/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    os-service-types
> +    requests-kerberos
> +    lxml
> +    oauthlib
> +    betamax
> +  ];
> +
> +  checkInputs = [ stestr requests-mock oslo-config oslo-utils hacking ];

On `checkInputs`, prefer one dependency per line because it will make future diff easier to read.
