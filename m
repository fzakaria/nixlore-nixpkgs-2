From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mypy-boto3-cognito-idp: init at 1.28.36
Date: Tue, 05 Sep 2023 20:39:38 +0000
Message-ID: <253315.rc1316383611@nixpkgs.nixlore.dev>
In-Reply-To: <253315@nixpkgs.nixlore.dev>
References: <253315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253315#discussion_r1316383611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy-boto3-builder/default.nix b/pkgs/development/python-modules/mypy-boto3-builder/default.nix
> @@ -30,6 +31,14 @@ buildPythonPackage rec {
>      hash = "sha256-43kyDgolXEu5J5OVaLKqjVdyWaobfGNvevNFh4CFjss=";
>    };
>  
> +  # There is no way to disable network access in mypy_boto3_builder command
> +  # so we have to patch it to make it work offline

Why not patch in a way instead?
