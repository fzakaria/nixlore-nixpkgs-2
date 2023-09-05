From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mypy-boto3-cognito-idp: init at 1.28.36
Date: Tue, 05 Sep 2023 20:40:22 +0000
Message-ID: <253315.rc1316384304@nixpkgs.nixlore.dev>
In-Reply-To: <253315.patch.bec2e724cd2d@nixpkgs.nixlore.dev>
References: <253315@nixpkgs.nixlore.dev> <253315.patch.bec2e724cd2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253315#discussion_r1316384304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      '';
> +
> +      installPhase = ''
> +        cp -r output/mypy_boto3_${toUnderscore serviceName}_package/. $out
> +      '';
> +    };
> +
> +  buildMypyBoto3Package = serviceName: version:

I don't think we generally do package generation like this in pythonPackages.
