From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3-credentials: 0.13 -> 0.14
Date: Thu, 29 Sep 2022 12:01:39 +0000
Message-ID: <191420.rc983453198@nixpkgs.nixlore.dev>
In-Reply-To: <191420.patch.86ef0bf5a04a@nixpkgs.nixlore.dev>
References: <191420@nixpkgs.nixlore.dev> <191420.patch.86ef0bf5a04a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191420#discussion_r983453198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/s3-credentials/default.nix b/pkgs/development/python-modules/s3-credentials/default.nix
> @@ -21,13 +22,14 @@ buildPythonPackage rec {
> [...]
> +    hash = "sha256-vKOcOSt9vscj5ixrHZGL6PRun/x38JLbni75nw2YAbg=";
>    };
>  
>    propagatedBuildInputs = [
>      click
>      click-default-group
>      boto3
> +    moto

This goes into checkInputs
