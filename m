From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2023-07-18
Date: Sat, 22 Jul 2023 18:31:42 +0000
Message-ID: <244135.rc1271330101@nixpkgs.nixlore.dev>
In-Reply-To: <244135.rc1271328682@nixpkgs.nixlore.dev>
References: <244135@nixpkgs.nixlore.dev> <244135.rc1271328682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244135#discussion_r1271330101
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
> @@ -3,25 +3,23 @@
> [...]
>  , pytestCheckHook
>  , jsonschema
>  }:
>  
>  buildPythonPackage rec {
>    pname = "botocore";
> -  version = "1.29.79"; # N.B: if you change this, change boto3 and awscli to a matching version
> +  version = "1.31.9"; # N.B: if you change this, change boto3 and awscli to a matching version

Thanks for catching that. I created https://github.com/NixOS/nixpkgs/pull/244878 against this branch to fix this, which can be pulled in. Or, we can feel free to ignore that for now, and I can rebase that after this branch gets merged.
