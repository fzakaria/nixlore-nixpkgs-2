From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python's Numba missing CUDA backend dependencies
Date: Fri, 01 Apr 2022 17:47:45 +0000
Message-ID: <166845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166845
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Numba includes not only CPU, but also [GPU programming capability](https://numba.pydata.org/numba-doc/dev/cuda/index.html). Most ML packages seem to include CUDA and CPU-only build options. It would be nice to have it for numba too.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open numba shell
2. Run any script using `@cuda.jit`
3. Enjoy `UNKNOWN_CUDA_ERROR`

### Expected behavior
`withCuda` option or package version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166845
