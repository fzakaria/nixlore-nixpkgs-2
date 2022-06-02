From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_python3Packages.osmnx:_1.1.2_=E2=86=92_1.2.0?=
Date: Thu, 02 Jun 2022 20:15:28 +0000
Message-ID: <175966.rc888377104@nixpkgs.nixlore.dev>
In-Reply-To: <175966.patch.d02c95c5b129@nixpkgs.nixlore.dev>
References: <175966@nixpkgs.nixlore.dev> <175966.patch.d02c95c5b129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175966#discussion_r888377104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/networkx/default.nix b/pkgs/development/python-modules/networkx/default.nix
> @@ -2,26 +2,25 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "networkx";
>    # upgrade may break sage, please test the sage build or ping @timokau on upgrade
> -  version = "2.7.1";
> +  version = "2.8.2";
> +  disabled = pythonOlder "3.8";

@timokau @omasanori @raskin @collares
