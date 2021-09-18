From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.envisage fails build/test:AttributeError: 'NoneType' object has no attribute 'shell'
Date: Sat, 18 Sep 2021 09:43:03 +0000
Message-ID: <138393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138393
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python39Packages.envisage` fails to build as: https://hydra.nixos.org/build/153066757

```
============ 20 failed, 205 passed, 4 skipped, 7 warnings in 4.12s =============
Error in atexit._run_exitfuncs:
Traceback (most recent call last):
  File "/build/envisage-6.0.1/envisage/plugins/ipython_kernel/kernelapp.py", line 188, in close
    self.close_shell()
  File "/build/envisage-6.0.1/envisage/plugins/ipython_kernel/kernelapp.py", line 205, in close_shell
    shell = self.kernel.shell
AttributeError: 'NoneType' object has no attribute 'shell'
```

### Notify maintainers

@knedlsepp 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python39Packages.envisage
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138393
