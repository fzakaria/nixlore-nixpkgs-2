From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coinmetrics-api-client: init at 2022.8.29.6
Date: Tue, 30 Aug 2022 16:12:41 +0000
Message-ID: <187521.rc958681001@nixpkgs.nixlore.dev>
In-Reply-To: <187521.patch.ef49a84500e0@nixpkgs.nixlore.dev>
References: <187521@nixpkgs.nixlore.dev> <187521.patch.ef49a84500e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187521#discussion_r958681001
X-GitHub-Login: SuperSandro2000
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

```suggestion
      pandas = [ pandas ];
```
https://github.com/coinmetrics/api-client-python/blob/2022.08.29.6/pyproject.toml#L42-L43
