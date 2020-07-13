From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libFuzzer from Clang/LLVM?
Date: Mon, 13 Jul 2020 09:55:06 +0000
Message-ID: <93049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93049
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that `libFuzzer` whould be provided with Clang or LLVM, I am suprised not to find it anywhere in the Nix generated packages.

**Project description**
LibFuzzer is in-process, coverage-guided, evolutionary fuzzing engine.

LibFuzzer is linked with the library under test, and feeds fuzzed inputs to the library via a specific fuzzing entrypoint (aka “target function”); the fuzzer then tracks which areas of the code are reached, and generates mutations on the corpus of input data in order to maximize the code coverage. The code coverage information for libFuzzer is provided by LLVM’s SanitizerCoverage instrumentation.

**Metadata**

* homepage URL: http://llvm.org/docs/LibFuzzer.html
* source URL: https://clang.llvm.org/get_started.html
* license: llvm
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93049
