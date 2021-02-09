From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imbalanced-learn: fix tests
Date: Tue, 09 Feb 2021 21:59:45 +0000
Message-ID: <112526.rc573274689@nixpkgs.nixlore.dev>
In-Reply-To: <112526.patch.7773122eec46@nixpkgs.nixlore.dev>
References: <112526@nixpkgs.nixlore.dev> <112526.patch.7773122eec46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112526#discussion_r573274689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
> @@ -32,5 +43,6 @@ buildPythonPackage rec {
>      description = "Library offering a number of re-sampling techniques commonly used in datasets showing strong between-class imbalance";
>      homepage = "https://github.com/scikit-learn-contrib/imbalanced-learn";
>      license = licenses.mit;
> +    maintainers = [ lib.maintainers.rmcgibbo ];

```suggestion
    maintainers = [ maintainers.rmcgibbo ];
```
