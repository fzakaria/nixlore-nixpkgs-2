From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: remove andreabedini
Date: Fri, 12 Feb 2021 13:14:23 +0000
Message-ID: <112863.rc575213920@nixpkgs.nixlore.dev>
In-Reply-To: <112863.patch.91c180188fd7@nixpkgs.nixlore.dev>
References: <112863@nixpkgs.nixlore.dev> <112863.patch.91c180188fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112863#discussion_r575213920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
> @@ -30,6 +30,5 @@ buildPythonPackage rec {
>      homepage = "https://github.com/awslabs/serverless-application-model";
>      description = "Python library to transform SAM templates into AWS CloudFormation templates";
>      license = lib.licenses.asl20;
> -    maintainers = [ lib.maintainers.andreabedini ];

In the future please add an empty maintainer field to make it clear that this package is unmaintained.
