From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: systemd-247.6: 1 advisory [5.5]
Date: Fri, 30 Jul 2021 19:34:30 +0000
Message-ID: <132158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132158
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=systemd&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=systemd+in%3Apath&type=Code)

* [ ] [CVE-2021-33910](https://nvd.nist.gov/vuln/detail/CVE-2021-33910) CVSSv3=5.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-33910

basic/unit-name.c in systemd prior to 246.15, 247.8, 248.5, and 249.1 has a Memory Allocation with an Excessive Size Value (involving strdupa and alloca for a pathname controlled by a local attacker) that results in an operating system crash.

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @andir
Cc @edolstra
Cc @flokli
Cc @kloenk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132158
