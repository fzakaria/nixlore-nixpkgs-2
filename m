From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: torchWithRocm
Date: Sun, 30 Jul 2023 20:32:10 +0000
Message-ID: <246250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246250
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/4zwj9qaidmdlfrj0s2sjg0cdw549hkka-python3.11-torch-2.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > /build/source/third_party/nvfuser/csrc/docs/documentation.h -> /build/source/third_party/nvfuser/csrc/docs/documentation.h [skipped, already hipified]
       > Successfully preprocessed all matching files.
       > no configure script, doing nothing
       > building
       > Executing setuptoolsBuildPhase
       > Traceback (most recent call last):
       >   File "/build/source/setup.py", line 224, in <module>
       >     from setuptools import setup, Extension, find_packages
       > ModuleNotFoundError: No module named 'setuptools'
       > /nix/store/7aprjn0yf6p06krg4087sxvilfp4c8yy-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/4zwj9qaidmdlfrj0s2sjg0cdw549hkka-python3.11-torch-2.0.1.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246250
