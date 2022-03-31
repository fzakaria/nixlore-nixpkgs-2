From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pytest-xdist: add hook to add flags
Date: Thu, 31 Mar 2022 13:32:34 +0000
Message-ID: <166486.rc839610397@nixpkgs.nixlore.dev>
In-Reply-To: <166486.rc839595625@nixpkgs.nixlore.dev>
References: <166486@nixpkgs.nixlore.dev> <166486.rc839595625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166486#discussion_r839610397
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
> @@ -25,9 +26,11 @@ buildPythonPackage rec {
>    buildInputs = [
>      pytest
>    ];
> -  checkInputs = [ pytestCheckHook filelock ];
> +  checkInputs = [ pytestCheckHook filelock pexpect ];

```
python3.9-pytest-xdist> SKIPPED [3] ../../nix/store/xqxk0viw75xf2vrdmf0na80r6cvq5g2j-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/pytester.py:1458: c
ould not import 'pexpect': No module named 'pexpect'
```
