From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: glibc-2.33-117: 3 advisories [9.8]
Date: Thu, 31 Mar 2022 19:50:22 +0000
Message-ID: <166641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166641
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=glibc&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=glibc+in%3Apath&type=Code)

* [ ] [CVE-2022-23218](https://nvd.nist.gov/vuln/detail/CVE-2022-23218) CVSSv3=9.8 (nixos-unstable)
* [ ] [CVE-2022-23219](https://nvd.nist.gov/vuln/detail/CVE-2022-23219) CVSSv3=9.8 (nixos-unstable)
* [ ] [CVE-2021-38604](https://nvd.nist.gov/vuln/detail/CVE-2021-38604) CVSSv3=7.5 (nixos-unstable)

## CVE details

### CVE-2022-23218

The deprecated compatibility function svcunix_create in the sunrpc module of the GNU C Library (aka glibc) through 2.34 copies its path argument on the stack without validating its length, which may result in a buffer overflow, potentially resulting in a denial of service or (if an application is not built with a stack protector enabled) arbitrary code execution.

### CVE-2022-23219

The deprecated compatibility function clnt_create in the sunrpc module of the GNU C Library (aka glibc) through 2.34 copies its hostname argument on the stack without validating its length, which may result in a buffer overflow, potentially resulting in a denial of service or (if an application is not built with a stack protector enabled) arbitrary code execution.

### CVE-2021-38604

In librt in the GNU C Library (aka glibc) through 2.34, sysdeps/unix/sysv/linux/mq_notify.c mishandles certain NOTIFY_REMOVED data, leading to a NULL pointer dereference. NOTE: this vulnerability was introduced as a side effect of the CVE-2021-33574 fix.

-----
Scanned versions: nixos-unstable: 710fed5a248.

Cc @edolstra
Cc @ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166641
