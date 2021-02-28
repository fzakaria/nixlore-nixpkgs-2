From: "dottedmag" <dottedmag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libxcrypt
Date: Sun, 28 Feb 2021 09:56:58 +0000
Message-ID: <114632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114632
X-GitHub-Login: dottedmag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`libxcrypt` is a library that provides strong cryptographic hashes for password hashing, such as bcrypt and yescrypt, as well as a number of legacy ones for backward compatibility (e.g. sha256).

It is API- and ABI-compatible with `libcrypt.so.1` provided by glibc. glibc intends to drop the library eventually: https://sourceware.org/legacy-ml/libc-alpha/2017-08/msg01257.html

This is a first step towards transitioning whole nixpkgs from libcrypt bundled in glibc, as described here: https://github.com/NixOS/nixpkgs/issues/112371

**Metadata**

* homepage URL: https://github.com/besser82/libxcrypt
* source URL: https://github.com/besser82/libxcrypt
* license: lgpl2.1+
* platforms: unix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114632
