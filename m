From: "3442" <3442@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCC runtime library exception?
Date: Sat, 08 Jul 2023 06:57:40 +0000
Message-ID: <242204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242204
X-GitHub-Login: 3442
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Packages licensed under the [GCC runtime library exception](https://www.gnu.org/licenses/gcc-exception-3.1.html) are not properly marked as such in their meta-attributes. It is also missing from `lib.licenses` altogether.

### Steps To Reproduce
Evaluate `gcc.cc.libgcc.meta.license`, this is currently `lib.licenses.gpl3Plus`.

### Expected behavior
`gcc.cc.libgcc.meta.license` should correspond to SPDX id `GPL-3.0-with-GCC-exception`.

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.20230607.edeacb7`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - channels(user): `""`
 - nixpkgs: `not found`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242204
