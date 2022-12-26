From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libusb1: add option to build with examples
Date: Mon, 26 Dec 2022 22:53:11 +0000
Message-ID: <207880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207880
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

recreate PR on `staging` branch

added withExamples to build all examples into examples/bin.

since the fxload package is outdated and source code moved to libusb's examples. I believe it is better to build fxload here and have it install to /sbin similarly to how fxload package does it.

this version of fxload supports USB3 devices.

Previous PR: https://github.com/NixOS/nixpkgs/pull/207513
Issue:: https://github.com/NixOS/nixpkgs/issues/207381

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207880
base-commit: a6737a24480abe888a4335fc7b36e1b04f3eec55
