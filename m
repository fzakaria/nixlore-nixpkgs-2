From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: qemu-6.2.0: 1 advisory [8.8]
Date: Thu, 14 Apr 2022 18:13:45 +0000
Message-ID: <168683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168683
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=qemu&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=qemu+in%3Apath&type=Code)

* [ ] [CVE-2022-1050](https://nvd.nist.gov/vuln/detail/CVE-2022-1050) CVSSv3=8.8 (nixos-unstable)

## CVE details

### CVE-2022-1050

Guest driver might execute HW commands when shared buffers are not yet allocated, potentially leading to a use-after-free condition.

-----
Scanned versions: nixos-unstable: ff9efb0724d.

Cc @alyssais
Cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168683
