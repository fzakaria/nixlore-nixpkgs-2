From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Wed, 25 Nov 2020 01:18:13 +0000
Message-ID: <102151.rc530046294@nixpkgs.nixlore.dev>
In-Reply-To: <102151.patch.39d78b67ecad@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev> <102151.patch.39d78b67ecad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#discussion_r530046294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/algopy/default.nix b/pkgs/development/python-modules/algopy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [ "algopy" ];
> +
> +  meta = with lib; {
> +    description = "Taylor Arithmetic Computation and Algorithmic Differentiation.";
> +    license = licenses.bsd2;
> +    homepage = "https://pythonhosted.org/algopy/";
> +    maintainers = [ maintainers.arthus ];

```suggestion
    maintainers = with maintainers; [ arthus ];
```
