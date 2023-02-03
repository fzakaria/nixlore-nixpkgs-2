From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Fri, 03 Feb 2023 01:37:30 +0000
Message-ID: <213832.rc1095261324@nixpkgs.nixlore.dev>
In-Reply-To: <213832.patch.6b1a62aab0fc@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.patch.6b1a62aab0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1095261324
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataproperty/default.nix b/pkgs/development/python-modules/dataproperty/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  # Tests fail, even on non-nixos
> +  pytestFlagsArray = builtins.concatMap (i: [ "--deselect" i ]) [
> +    "test/test_dataproperty.py::Test_DataPeroperty_len::test_normal_ascii_escape_sequence"
> +    "test/test_dataproperty.py::Test_DataPeroperty_is_include_ansi_escape::test_normal"
> +    "test/test_dataproperty.py::Test_DataPeroperty_repr::test_normal"
> +  ];
> +
> +  src = fetchFromGitHub {

Same here.
