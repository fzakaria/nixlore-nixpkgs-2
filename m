From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: qemu-6.1.1: 1 advisory [8.8]
Date: Thu, 14 Apr 2022 18:13:42 +0000
Message-ID: <168682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168682
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=qemu&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=qemu+in%3Apath&type=Code)

* [ ] [CVE-2022-1050](https://nvd.nist.gov/vuln/detail/CVE-2022-1050) CVSSv3=8.8 (nixos-21.11)

## CVE details

### CVE-2022-1050

Guest driver might execute HW commands when shared buffers are not yet allocated, potentially leading to a use-after-free condition.

-----
Scanned versions: nixos-21.11: a62ce97f92b.

Cc @alyssais
Cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168682
