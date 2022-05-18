From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.marshmallow: 3.13.0 -> 3.15.0
Date: Wed, 18 May 2022 15:09:38 +0000
Message-ID: <173429.rc876021833@nixpkgs.nixlore.dev>
In-Reply-To: <173429.patch.53466092bf22@nixpkgs.nixlore.dev>
References: <173429@nixpkgs.nixlore.dev> <173429.patch.53466092bf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173429#discussion_r876021833
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
> @@ -48,10 +49,15 @@ buildPythonPackage rec {
>      pyyaml
>    ];
>  
> +  disabledTests = [
> +    # Assertion issue with the decimal places
> +    "test_get_numeric_types_distance"

The tests all succeeded for me, why did you disable this one?
