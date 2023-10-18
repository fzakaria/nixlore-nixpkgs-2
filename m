From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:38:29 +0000
Message-ID: <228099.rc1364509703@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.6a1727ac06e3@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.6a1727ac06e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1364509703
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/axisregistry/default.nix b/pkgs/development/python-modules/axisregistry/default.nix
> @@ -18,15 +19,18 @@ buildPythonPackage rec {
> [...]
> +    pythonRelaxDepsHook
>      setuptools-scm
>    ];
>    nativeCheckInputs = [
>      pytestCheckHook
>    ];
>  
> +  pythonRelaxDeps = [ "protobuf" ];

This can also be squashed to the `axisregistry: init` commit. Also, put the reason explained in the commit message in a comment, instead of in the commit message.
