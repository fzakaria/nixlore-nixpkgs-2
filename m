From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kotlin-native
Date: Thu, 16 Sep 2021 14:57:35 +0000
Message-ID: <138153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138153
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Kotlin Native backend (LLVM), tools (example, `cinterop`) and std library.

**Metadata**

* homepage URL: https://kotlinlang.org/docs/native-overview.html
* source URL: https://github.com/JetBrains/kotlin
* license: Apache 2
* platforms: Linux-x86, Darwin-{x86, AArch64}, Windows NT-x86

This issue is mainly to talk a bit about the inclusion before sending a merge request. I think there are 3 options and I am not familiar enough with nixpkgs conventions (or if no conventions exist what the current maintainers would prefer):

a) Include it in the default kotlin package with a flag or as a subexpression.
b) Include it alongside the default kotlin package (`pkgs/development/compilers/kotlin/native.nix`) as a separate package on top-level.
c) Include it as another compiler separate from the current kotlin package (`pkgs/development/compilers/kotlin-native/default.nix`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138153
