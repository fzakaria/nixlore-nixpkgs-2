From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Tue, 20 Jul 2021 19:23:58 +0000
Message-ID: <130847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### nixpkgs-check report

**version:** `nixpkgs-check v0.1.0` on NixOS 21.05, sandbox = "true"
**packages declared changed:** {"python3Packages.pyrsistent", "qmk", "qmk-udev-rules", "python3Packages.pyusb"}
**manual tests declared performed:**
 * ✔ built on NixOS
 * 😢 not built on MacOS
 * 😢 not built on Other Linux distributions
 * manually compile and flash a moonlander keyboard as per the official documentation

**complies with contributing.md:** ✔ yes
**package python3Packages.pyrsistent:** ✔ continued building
**package qmk:** ✔ continued building
**package qmk-udev-rules:** 💚 started building again
**package python3Packages.pyusb:** ✔ continued building
**closure size for python3Packages.pyrsistent:** ✔ increased by 2.6 KB, from 98.8 MB to 98.8 MB
**tests of python3Packages.pyrsistent:** 😢 there are no tests

**closure size for qmk:** 😢 increased by 2.4 GB, from 181.5 MB to 2.6 GB
**tests of qmk:** 😢 there are no tests
**binaries of qmk:**
  * *updated binaries:*
    * ✔ qmk continued running successfully


**tests of qmk-udev-rules:** 😢 there are no tests

**closure size for python3Packages.pyusb:** ✔ increased by 2.6 KB, from 150.5 MB to 150.5 MB
**tests of python3Packages.pyusb:** 😢 there are no tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130847
base-commit: b4797eaffc45f360849067549c709295f0c0c1d2
