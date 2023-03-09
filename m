From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.backendStdenv: mismatch with stdenv causes libstdc++ errors
Date: Thu, 09 Mar 2023 14:23:03 +0000
Message-ID: <220341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220341
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Per https://github.com/NixOS/nixpkgs/pull/218265#issuecomment-1456134843, when using CUDA-enabled `scipy` it is possible to run into `libstdc++.so.6: version 'GLIBCXX_3.4.30' not found` errors.

Historically the fix for this problem has been to ensure the derivations of CUDA-enabled packages use a compiler compatible with the version of NVCC being used, instead of the default compiler provided by `stdenv`.

### Additional context

This is a followup from https://github.com/NixOS/nixpkgs/pull/218265.

### Notify maintainers

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220341
