From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.pendulum fails with missing setup.py
Date: Tue, 11 Aug 2020 18:15:42 +0000
Message-ID: <95204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95204
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
IOError: [Errno 2] No such file or directory: 'setup.py'
builder for '/nix/store/4jsxdfl8xa3ys7cnxraixk8b0jg1bh0r-python2.7-pendulum-2.1.2.drv' failed with exit code 1
```
**To Reproduce**
Steps to reproduce the behavior:
1. git checkout master
2. nix-build -A python3Packages.pendulum

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.pendulum
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95204
