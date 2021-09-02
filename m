From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intensity-normalization: init at 2.0.1
Date: Thu, 02 Sep 2021 05:07:04 +0000
Message-ID: <136414.rc700748132@nixpkgs.nixlore.dev>
In-Reply-To: <136414.patch.e2ffd42cd3b7@nixpkgs.nixlore.dev>
References: <136414@nixpkgs.nixlore.dev> <136414.patch.e2ffd42cd3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136414#discussion_r700748132
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2957,6 +2957,12 @@ with pkgs;
>  
>    inklecate = callPackage ../development/compilers/inklecate {};
>  
> +  intensity-normalization = callPackage ../applications/science/biology/intensity-normalization {
> +    inherit (python3Packages)
> +      buildPythonPackage fetchPypi pythonOlder pytestCheckHook
> +      matplotlib nibabel numpy scikit-fuzzy scikitimage scikitlearn scipy statsmodels;

```suggestion
      matplotlib nibabel numpy scikit-fuzzy scikitimage scikit-learn scipy statsmodels;
```
