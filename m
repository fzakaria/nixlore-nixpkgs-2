From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aws-lambda-builders: 1.37.0 -> 1.39.0
Date: Thu, 17 Aug 2023 19:09:55 +0000
Message-ID: <244401.rc1297632263@nixpkgs.nixlore.dev>
In-Reply-To: <244401.patch.a519ae8d8651@nixpkgs.nixlore.dev>
References: <244401@nixpkgs.nixlore.dev> <244401.patch.a519ae8d8651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244401#discussion_r1297632263
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-lambda-builders/default.nix b/pkgs/development/python-modules/aws-lambda-builders/default.nix
> @@ -20,7 +20,7 @@ buildPythonPackage rec {
>      owner = "awslabs";

```suggestion
    owner = "aws";
```

Repository has been moved to https://github.com/aws/aws-lambda-builders
