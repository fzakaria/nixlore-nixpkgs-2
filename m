From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-dynamodb-lock: init at 0.9.3
Date: Sat, 07 Aug 2021 17:11:25 +0000
Message-ID: <117862.rc684656303@nixpkgs.nixlore.dev>
In-Reply-To: <117862.patch.386957b291e3@nixpkgs.nixlore.dev>
References: <117862@nixpkgs.nixlore.dev> <117862.patch.386957b291e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117862#discussion_r684656303
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dynamodb-lock/default.nix b/pkgs/development/python-modules/python-dynamodb-lock/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [ boto3 ];
> +  checkInputs = [ pytestCheckHook ];
> +  pythonImportsCheck = [ "python_dynamodb_lock" ];
> +
> +  meta = with lib; {
> +    description = "Python package that emulates the dynamodb-lock-client java library from awslabs";

```suggestion
    description = "Python package that emulates the dynamodb-lock-client java library from awslabs - a fork by 'whatnick'";
```
