From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sentry-sdk: 1.4.3 -> 1.5.0
Date: Sun, 05 Dec 2021 09:07:01 +0000
Message-ID: <146466.rc762532209@nixpkgs.nixlore.dev>
In-Reply-To: <146466.rc752309047@nixpkgs.nixlore.dev>
References: <146466@nixpkgs.nixlore.dev> <146466.rc752309047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146466#discussion_r762532209
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
> @@ -55,8 +81,11 @@ buildPythonPackage rec {
>    postCheck = "unset NIX_REDIRECTS LD_PRELOAD";
>  
>    # no tests
> -  doCheck = false;
> -  pythonImportsCheck = [ "sentry_sdk" ];
> +  doCheck = true;

Thanks for the information.
