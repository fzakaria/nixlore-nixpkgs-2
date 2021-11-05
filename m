From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aws-sam-cli: 1.29.0 -> 1.35.0, fix build
Date: Fri, 05 Nov 2021 18:31:08 +0000
Message-ID: <144773.rc743893669@nixpkgs.nixlore.dev>
In-Reply-To: <144773.patch.b09fcdb0be40@nixpkgs.nixlore.dev>
References: <144773@nixpkgs.nixlore.dev> <144773.patch.b09fcdb0be40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144773#discussion_r743893669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -42,10 +44,14 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>        --replace "docker~=4.2.0" "docker>=4.2.0" \
>        --replace "requests==" "requests #" \
> -      --replace "watchdog==" "watchdog #"
> +      --replace "watchdog==" "watchdog #" \
> +      --replace "aws_lambda_builders==" "aws-lambda-builders #" \
> +      --replace "typing_extensions==" "typing-extensions #" \
> +      --replace "regex==" "regex #" \
> +      --replace "tzlocal==3.0" "tzlocal==2.1"

```suggestion
      --replace "tzlocal==3.0" "tzlocal==2.*"
```
