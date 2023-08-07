From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] streamdeck-ui: 2.0.6 -> 3.0.1
Date: Mon, 07 Aug 2023 02:03:16 +0000
Message-ID: <247618.c1667076630@nixpkgs.nixlore.dev>
In-Reply-To: <247618@nixpkgs.nixlore.dev>
References: <247618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247618#issuecomment-1667076630
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `nixpkgs-review`:
```
1 package failed to build:
python311Packages.pyside6

7 packages built:
python310Packages.pyside6 python310Packages.shiboken6 python311Packages.shiboken6 smb3-foundry streamdeck-ui streamdeck-ui.dist syncplay
```
```
Traceback (most recent call last):
  File "/build/pyside-setup-everywhere-src-6.5/setup.py", line 32, in <module>
    from build_scripts.main import get_package_version, check_allowed_python_version
  File "/build/pyside-setup-everywhere-src-6.5/build_scripts/main.py", line 11, in <module>
    from packaging.version import parse as parse_version
ModuleNotFoundError: No module named 'packaging'
/nix/store/7aprjn0yf6p06krg4087sxvilfp4c8yy-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
```
