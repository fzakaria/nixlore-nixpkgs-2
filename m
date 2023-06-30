From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_hal-hardware-analyzer_3.3.0_=E2=86=92_4.2.0?=
Date: Fri, 30 Jun 2023 14:10:05 +0000
Message-ID: <240729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240729
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: hal-hardware-analyzer
- Latest released version: 4.2.0
- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

I tried to do it myself, but I encountered issues with the vendored dependencies. This is an upstream limitation that should be reported. I tried to patch `hal`'s cmake files to allow support for unvendored dependencies, and then add that patch to my Nixpkgs checkout, though without success. My progress is at:

- https://github.com/NixOS/nixpkgs/compare/master...doronbehar:nixpkgs:pkg/hal-hardware-analyzer
- https://github.com/emsec/hal/compare/master...doronbehar:hal:no-vendoring

I encountered this issue while working on https://github.com/NixOS/nixpkgs/pull/240714 .

**Notify maintainers**

@ris @shamilton

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240729
