From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_rocm-related:_5.4.0_=E2=86=92_5.4.1_&_various?= =?utf-8?q?_fixes/changes?=
Date: Fri, 16 Dec 2022 19:31:52 +0000
Message-ID: <206421.rc1051089530@nixpkgs.nixlore.dev>
In-Reply-To: <206421.patch.61ac4200206f@nixpkgs.nixlore.dev>
References: <206421@nixpkgs.nixlore.dev> <206421.patch.61ac4200206f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206421#discussion_r1051089530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-automodapi/default.nix b/pkgs/development/python-modules/sphinx-automodapi/default.nix
> @@ -46,6 +46,7 @@ buildPythonPackage rec {
>    ];
>  
>    pythonImportsCheck = [ "sphinx_automodapi" ];
> +  doCheck = false; # Failed to establish a new connection: [Errno -3] Temporary failure in name resolution'

Which test requires internet?
