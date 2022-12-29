From: "zamazan4ik" <zamazan4ik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build clang package with PGO
Date: Thu, 29 Dec 2022 03:52:11 +0000
Message-ID: <208188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208188
X-GitHub-Login: zamazan4ik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
LLVM supports building Clang with PGO (https://llvm.org/docs/HowToBuildWithPGO.html). Using PGO for compilers has a huge impact on compiler performance. E.g. many distros are already building GCC (which also supports PGO builds) with PGO. I think for the users would be beneficial to have faster Clang binaries.

Locally I usually build my own Clang version. According to my tests, it could bring up to 20% performance.

Additionally, you could consider using LLVM BOLT as an additional optimization step, but I guess it should be discussed in another issue after the PGO implementation.

### Expected behavior
`clang` package will be PGO-optimized.

### Other notes
It's not actually a bug - just an improvement request. Feel free to assign to the more proper category.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208188
