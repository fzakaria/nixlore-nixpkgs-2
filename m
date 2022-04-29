From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aws-lambda-builders: 1.14.0 -> 1.15.0
Date: Fri, 29 Apr 2022 17:23:30 +0000
Message-ID: <170578.rc862002160@nixpkgs.nixlore.dev>
In-Reply-To: <170578.rc861773083@nixpkgs.nixlore.dev>
References: <170578@nixpkgs.nixlore.dev> <170578.rc861773083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170578#discussion_r862002160
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-lambda-builders/default.nix b/pkgs/development/python-modules/aws-lambda-builders/default.nix
> @@ -10,16 +10,16 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
>      owner = "awslabs";
>      repo = "aws-lambda-builders";
> -    rev = "v${version}";
> -    sha256 = "sha256-ypzo0cYvP8LV74cQMzHIFDk3LH0bbEB4UxPxRuqe2fc=";
> +    rev = "refs/tags/v${version}";

It comes from here: https://github.com/NixOS/nixpkgs/commit/7f5915b04801f383a3504a011601e2fb09dfedf8
