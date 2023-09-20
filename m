From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider removing old C & C++ compilers (gcc48, gcc49, clang_5)
Date: Wed, 20 Sep 2023 15:45:58 +0000
Message-ID: <256320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256320
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs` has some pretty old C and C++ compilers, particularly `gcc48`, `gcc49`, and `clang_5`.

Afaict none of them are used anywhere.

There was an attempt to remove `gcc49` in #77985, but it was ultimately kept. One argument in favor of keeping the gccs around was `mobile-nixos`, but that does not seem to use them any more.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256320
