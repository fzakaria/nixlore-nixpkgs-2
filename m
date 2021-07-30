From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: glibc-2.32-48: 2 advisories [9.8]
Date: Fri, 30 Jul 2021 19:27:25 +0000
Message-ID: <132121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132121
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=glibc&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=glibc+in%3Apath&type=Code)

* [x] [CVE-2021-33574](https://nvd.nist.gov/vuln/detail/CVE-2021-33574) CVSSv3=9.8 (nixos-21.05)
* [x] [CVE-2021-27645](https://nvd.nist.gov/vuln/detail/CVE-2021-27645) CVSSv3=2.5 (nixos-21.05)

## CVE details

### CVE-2021-33574

The mq_notify function in the GNU C Library (aka glibc) versions 2.32 and 2.33 has a use-after-free. It may use the notification thread attributes object (passed through its struct sigevent parameter) after it has been freed by the caller, leading to a denial of service (application crash) or possibly unspecified other impact.

### CVE-2021-27645

The nameserver caching daemon (nscd) in the GNU C Library (aka glibc or libc6) 2.29 through 2.33, when processing a request for netgroup lookup, may crash due to a double-free, potentially resulting in degraded service or Denial of Service on the local system. This is related to netgroupcache.c.

-----
Scanned versions: nixos-21.05: 2262d7863a6.

Cc @edolstra
Cc @ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132121
