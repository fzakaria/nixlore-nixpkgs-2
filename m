From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: SharpZipLib-0.86.0: 1 advisory [9.8]
Date: Fri, 18 Feb 2022 15:20:48 +0000
Message-ID: <160635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160635
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=SharpZipLib&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=SharpZipLib+in%3Apath&type=Code)

* [ ] [CVE-2021-32840](https://nvd.nist.gov/vuln/detail/CVE-2021-32840) CVSSv3=9.8 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-32840

SharpZipLib (or #ziplib) is a Zip, GZip, Tar and BZip2 library. Prior to version 1.3.3, a TAR file entry `../evil.txt` may be extracted in the parent directory of `destFolder`. This leads to arbitrary file write that may lead to code execution. The vulnerability was patched in version 1.3.3.

-----
Scanned versions: nixos-21.11: 2128d0aa28e; nixos-unstable: 5aaed40d22f.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160635
