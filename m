From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coinmetrics-api-client: init at 2022.8.29.6
Date: Tue, 30 Aug 2022 17:15:35 +0000
Message-ID: <187521.rc958740329@nixpkgs.nixlore.dev>
In-Reply-To: <187521.rc958681001@nixpkgs.nixlore.dev>
References: <187521@nixpkgs.nixlore.dev> <187521.rc958681001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187521#discussion_r958740329
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coinmetrics-api-client/default.nix b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pytest-mock
> +  ];
> +
> +  pythonImportsCheck = [ "coinmetrics.api_client" ];
> +
> +  passthru = {
> +    optional-dependencies = {
> +      complete = [ pandas ];

Thanks. Should the manual also be updated?

https://user-images.githubusercontent.com/543423/187499728-f843db73-e28f-470e-819e-7e14e8e6a07b.png
