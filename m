From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package "vistafonts" fails sha1 check
Date: Mon, 02 Nov 2020 08:41:52 +0000
Message-ID: <102450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102450
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to install the font-package nixos.vistafonts, the installation fails because of a mismatch of the SHA-checksum.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA nixos.vistafonts

**Expected behavior**
The fonts are downloaded and installed.

The SHA should match the specification in:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/vista-fonts/default.nix#L24

but it is different (0cnvy...)

**Additional context**
This package is unfree.

**Notify maintainers**
@edolstra 

**Metadata**

system: x86_64-linux
host os: Linux 5.4.72, NixOS, 20.09.1500.edb26126d98 (Nightingale)
sandbox: yes
version nix-env (Nix) 2.3.7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102450
