From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pytest-rerunfailures:_10.3_?= =?utf-8?q?=E2=86=92_11.0?=
Date: Wed, 01 Feb 2023 01:30:05 +0000
Message-ID: <213866.rc1092656553@nixpkgs.nixlore.dev>
In-Reply-To: <213866.rc1092651109@nixpkgs.nixlore.dev>
References: <213866@nixpkgs.nixlore.dev> <213866.rc1092651109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213866#discussion_r1092656553
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-rerunfailures/default.nix b/pkgs/development/python-modules/pytest-rerunfailures/default.nix
> @@ -1,23 +1,22 @@
> [...]
>  
> -  nativeCheckInputs = [ mock pytest ];
> +  buildInputs = [ pytest ];
>  
> -  checkPhase = ''
> -    py.test test_pytest_rerunfailures.py
> -  '';
> +  nativeCheckInputs = [ mock pytestCheckHook ];

Indeed. [Removed](https://github.com/NixOS/nixpkgs/compare/0d1bad0fbc58697bfac4babaf5816010cba72a57..1c9241f1f5a72ef1b464ebf621a545bb388b8e49) now.
