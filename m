From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.redshift-connector: init at 2.0.910
Date: Sat, 28 Jan 2023 19:16:36 +0000
Message-ID: <213053.rc1089797283@nixpkgs.nixlore.dev>
In-Reply-To: <213053.patch.577fa81532e6@nixpkgs.nixlore.dev>
References: <213053@nixpkgs.nixlore.dev> <213053.patch.577fa81532e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213053#discussion_r1089797283
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redshift-connector/default.nix b/pkgs/development/python-modules/redshift-connector/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pytest-mock
> +  ];
> +
> +  # integration tests require a Redshift cluster
> +  pytestFlagsArray = [ "test/unit" ];
> +
> +  meta = {
> +    description = "Redshift interface library";

```suggestion
    changelog = "https://github.com/aws/amazon-redshift-python-driver/releases/tag/v${version}";
    description = "Redshift interface library";
```

Reference the changelog URL pattern.
