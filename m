From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixosTests.bpf: disable kfunc test on aarch64
Date: Sat, 04 Feb 2023 05:02:16 +0000
Message-ID: <214485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214485
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

commit fd5d7b258694 ("tests/bpf: add module BTF test") added a new test for module BTF, but that test does not work on aarch64. (merged in https://github.com/NixOS/nixpkgs/pull/214001 )

This is not a regression (kfuncs didn't work on bpftrace 0.16, even if you do not use features requiring BTF like argument name or type), so just disable the test on aarch64 until it is fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214485
base-commit: 826418fc35e4cd6e85a88edd389cb249a7aa9671
