From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:39:17 +0000
Message-ID: <228099.rc1364510413@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.16fc4bb760b4@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.16fc4bb760b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1364510413
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gflanguages/default.nix b/pkgs/development/python-modules/gflanguages/default.nix
> @@ -18,17 +19,20 @@ buildPythonPackage rec {
> [...]
>    nativeCheckInputs = [
> +    pythonRelaxDepsHook
>      pytestCheckHook
>      uharfbuzz
>      youseedee
>    ];
>  
> +  pythonRelaxDeps = [ "protobuf" ];

Same here.
