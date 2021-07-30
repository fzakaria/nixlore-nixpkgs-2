From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: micronaut-1.3.7: 1 advisory [7.5]
Date: Fri, 30 Jul 2021 19:34:11 +0000
Message-ID: <132141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132141
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=micronaut&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=micronaut+in%3Apath&type=Code)

* [ ] [CVE-2021-32769](https://nvd.nist.gov/vuln/detail/CVE-2021-32769) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-32769

Micronaut is a JVM-based, full stack Java framework designed for building JVM applications. A path traversal vulnerability exists in versions prior to 2.5.9. With a basic configuration, it is possible to access any file from a filesystem, using "/../../" in the URL. This occurs because Micronaut does not restrict file access to configured paths. The vulnerability is patched in version 2.5.9. As a workaround, do not use `**` in mapping, use only `*`, which exposes only flat structure of a directory not allowing traversal. If using Linux, another workaround is to run micronaut in chroot.

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @moaxcp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132141
