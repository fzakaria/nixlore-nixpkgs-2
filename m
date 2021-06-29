From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.faker: 6.6.3 -> 8.8.2
Date: Tue, 29 Jun 2021 17:56:51 +0000
Message-ID: <128645.rc660844238@nixpkgs.nixlore.dev>
In-Reply-To: <128645.patch.6b1c07fb05fa@nixpkgs.nixlore.dev>
References: <128645@nixpkgs.nixlore.dev> <128645.patch.6b1c07fb05fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128645#discussion_r660844238
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/faker/default.nix b/pkgs/development/python-modules/faker/default.nix
> @@ -6,16 +6,17 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "Faker";
> -  version = "6.6.3";
> +  version = "8.8.2";
>  
>    src = fetchPypi {
>      inherit pname version;

```suggestion
    pname = "Faker";
    inherit version;
```
