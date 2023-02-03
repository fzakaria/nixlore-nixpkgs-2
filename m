From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Fri, 03 Feb 2023 01:37:22 +0000
Message-ID: <213832.rc1095261103@nixpkgs.nixlore.dev>
In-Reply-To: <213832.patch.6b1a62aab0fc@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.patch.6b1a62aab0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1095261103
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataproperty/default.nix b/pkgs/development/python-modules/dataproperty/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "dataproperty";
> +  version = "0.55.0";
> +
> +  propagatedBuildInputs = [ mbstrdecoder typepy ];
> +
> +  checkInputs = [ pytestCheckHook termcolor ];

pytestCheckHook should be in nativeCheckInputs.
