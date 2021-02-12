From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: remove andreabedini
Date: Fri, 12 Feb 2021 06:55:10 +0000
Message-ID: <112863.rc575020116@nixpkgs.nixlore.dev>
In-Reply-To: <112863.patch.91c180188fd7@nixpkgs.nixlore.dev>
References: <112863@nixpkgs.nixlore.dev> <112863.patch.91c180188fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112863#discussion_r575020116
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
> @@ -30,6 +30,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/awslabs/serverless-application-model";
>      description = "Python library to transform SAM templates into AWS CloudFormation templates";
>      license = lib.licenses.asl20;
> -    maintainers = [ lib.maintainers.andreabedini ];
> +    maintainers = [ ];

Just delete this line instead of leaving it as an empty list
