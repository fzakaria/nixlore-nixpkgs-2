From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.awslambdaric: init at 1.0.0
Date: Thu, 08 Apr 2021 08:00:17 +0000
Message-ID: <118771.rc609423749@nixpkgs.nixlore.dev>
In-Reply-To: <118771.patch.2f9af402ffb1@nixpkgs.nixlore.dev>
References: <118771@nixpkgs.nixlore.dev> <118771.patch.2f9af402ffb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118771#discussion_r609423749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awslambdaric/default.nix b/pkgs/development/python-modules/awslambdaric/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  checkInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "awslambdaric" "runtime_client" ];
> +
> +  meta = with lib; {
> +    description = "AWS Lambda Runtime Interface Client for Python";
> +    homepage =
> +      "https://github.com/aws/aws-lambda-python-runtime-interface-client";

```suggestion
    homepage = "https://github.com/aws/aws-lambda-python-runtime-interface-client";
```
