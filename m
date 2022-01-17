From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: glibc-2.33-59: 1 advisory [7.5]
Date: Mon, 17 Jan 2022 10:17:41 +0000
Message-ID: <155322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155322
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=glibc&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=glibc+in%3Apath&type=Code)

* [ ] [CVE-2021-38604](https://nvd.nist.gov/vuln/detail/CVE-2021-38604) CVSSv3=7.5 (nixos-unstable)

## CVE details

### CVE-2021-38604

In librt in the GNU C Library (aka glibc) through 2.34, sysdeps/unix/sysv/linux/mq_notify.c mishandles certain NOTIFY_REMOVED data, leading to a NULL pointer dereference. NOTE: this vulnerability was introduced as a side effect of the CVE-2021-33574 fix.

-----
Scanned versions: nixos-unstable: 5aaed40d22f.

Cc @edolstra
Cc @ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155322
