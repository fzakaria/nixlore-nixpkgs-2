From: "npatsakula" <npatsakula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LLVM Bolt
Date: Mon, 06 Jun 2022 10:48:33 +0000
Message-ID: <176536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176536
X-GitHub-Login: npatsakula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**This project should be part of the `llvmPackage_14.bintools-unwrapped`, but it's missing.**

BOLT is a post-link optimizer developed to speed up large applications.

It achieves the improvements by optimizing application's code layout based on execution profile gathered by sampling profiler, such as Linux perf tool. An overview of the ideas implemented in BOLT along with a discussion of its potential and current results is available in [CGO'19 paper](https://research.fb.com/publications/bolt-a-practical-binary-optimizer-for-data-centers-and-beyond/).

**Metadata**

* homepage URL: https://github.com/llvm/llvm-project/tree/main/bolt
* source URL: https://github.com/llvm/llvm-project/tree/main/bolt
* license: Apache License v2.0 with LLVM Exceptions
* platforms: unix, linux, darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176536
