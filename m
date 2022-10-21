From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.cupy is broken
Date: Fri, 21 Oct 2022 14:05:57 +0000
Message-ID: <197073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197073
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

From what I could tell this was only mentioned in some comment of a closed PR.

This is blocking me from wrapping up a flake for Invoke AI (a Stable Diffusion webui).

Any help/advice would be appreciated.

This was described on Discourse by @aidalgol : https://discourse.nixos.org/t/undefined-symbol-in-pyx-based-package/22025

```
cupy_backends/cuda/libs/cutensor.cpp:5717:17: error: ‘CUTENSOR_VERSION’ was not declared in this scope; did you mean ‘CUTENSOR_OP_SIN’?
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197073
