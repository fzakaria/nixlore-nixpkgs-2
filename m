From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Partially_revert_"pythonPackages.setuptools-rus?= =?utf-8?q?t:_cleanup,_add_python=E2=80=A6?=
Date: Thu, 04 Mar 2021 00:04:33 +0000
Message-ID: <115026.rc586907160@nixpkgs.nixlore.dev>
In-Reply-To: <115026.patch.76e222e62fed@nixpkgs.nixlore.dev>
References: <115026@nixpkgs.nixlore.dev> <115026.patch.76e222e62fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115026#discussion_r586907160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
> @@ -22,10 +22,6 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ semantic-version setuptools toml ];
>  
> -  # no tests
> -  doCheck = false;
> -  pythonImportsCheck = [ "setuptools_rust" ];

That can stay and just makes sure the module is importable.
