From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cffi: ModuleNotFoundError: No module named '_cffi_backend'
Date: Mon, 26 Apr 2021 10:24:35 +0000
Message-ID: <120718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120718
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using cffi as dependency to other python projects like bcrypt and homeassistant, it fails to compile as it does not include the _cffi_backend submodule.

**To Reproduce**
Steps to reproduce the behavior:
One way would be to install home-assistant with python 3.9

**Expected behavior**
To be able to compile and dependency resolution to be solved

**Screenshots**
N/A

**Additional context**
In the documentation it is stated that this is a common packaging error; and there are clues how to solve it. https://cffi.readthedocs.io/en/latest/cdef.html?highlight=backend
I tried to solve it myself but python packaging is beyond my current understanding.

One other solution is posted here: https://github.com/pyinstaller/pyinstaller/issues/1684#issuecomment-590288201 (that would need to be converted to the nix language

**Notify maintainers**

@domenkozar @LnL7
**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"i686-linux"`
 - host os: `Linux 5.10.29, NixOS, 21.05.git.441f8ef8e4fM (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120718
