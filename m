From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages: fix hash mismatch for cuda=10.1 cudnn=7.6.5
Date: Sun, 10 Apr 2022 21:36:30 +0000
Message-ID: <168189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168189
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes

```
error: hash mismatch in fixed-output derivation '/nix/store/f6wrlm8wmnm133qc737svji6khpwlx04-cudnn-10.1-linux-x64-v7.6.5.32.tgz.drv':
         specified: sha256-YAJn8squ0v1Y6yFLpmnY6jXzlqfRm5SCLms2+fcIjCA=
            got:    sha256-fq7IA5osMKsLx1jTA1iHZ2k972v0myJIWiwAvy4TbLM=
error: 1 dependencies of derivation '/nix/store/a4h5iwazp6cw11489gbwh4fybgzhnsf5-cudatoolkit-10.1-cudnn-7.6.5.drv' failed to build
```

CC @NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168189
base-commit: 5949b253ad1730633e2d4b848a688be24691096c
