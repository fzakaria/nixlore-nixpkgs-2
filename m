From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.ghostscript
Date: Tue, 29 Aug 2023 13:55:54 +0000
Message-ID: <252149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252149
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build pkgsMusl.ghostscript

### Build log

https://termbin.com/inu1


### Additional context

#219421 

Alpine seems to have a patch for this: https://git.alpinelinux.org/aports/tree/main/ghostscript/fix-sprintf.patch
But I'm not sure if that's the proper fix.

### Notify maintainers

@risicle @trofi who participated on the aforementioned PR

### Metadata

0865f1f4d73b9046eb7e6ec8212ef8d1f157c3ff is the first bad commit

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252149
