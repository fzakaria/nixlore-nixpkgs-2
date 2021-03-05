From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pandas:_1.1.5_=E2=86=92_1.2.3?=
Date: Fri, 05 Mar 2021 16:13:00 +0000
Message-ID: <115199.rc588428809@nixpkgs.nixlore.dev>
In-Reply-To: <115199.patch.e5db1bbce70e@nixpkgs.nixlore.dev>
References: <115199@nixpkgs.nixlore.dev> <115199.patch.e5db1bbce70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115199#discussion_r588428809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -28,14 +28,12 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "06vhk75hmzgv1sfbjzgnsw9x10h7y6bd6s6z7d6lfnn7wcgc83zi";
> +    sha256 = "sha256-328QuFrveluyUlmtZRrRzB1rsJAAWVyrR+cYy6wlCx0=";
>    };
> -  # See https://github.com/scipy/scipy/issues/13585 and https://github.com/pandas-dev/pandas/pull/40020
> -  patches = [ ./fix-tests.patch ];

Can we delete the patch file?
