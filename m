From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: freerdp-2.4.1: 2 advisories [9.8]
Date: Wed, 11 May 2022 09:22:18 +0000
Message-ID: <172485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172485
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=freerdp&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=freerdp+in%3Apath&type=Code)

* [ ] [CVE-2022-24883](https://nvd.nist.gov/vuln/detail/CVE-2022-24883) CVSSv3=9.8 (nixos-21.11)
* [ ] [CVE-2022-24882](https://nvd.nist.gov/vuln/detail/CVE-2022-24882) CVSSv3=7.5 (nixos-21.11)

## CVE details

### CVE-2022-24883

FreeRDP is a free implementation of the Remote Desktop Protocol (RDP). Prior to version 2.7.0, server side authentication against a `SAM` file might be successful for invalid credentials if the server has configured an invalid `SAM` file path. FreeRDP based clients are not affected. RDP server implementations using FreeRDP to authenticate against a `SAM` file are affected. Version 2.7.0 contains a fix for this issue. As a workaround, use custom authentication via `HashCallback` and/or ensure the `SAM` database path configured is valid and the application has file handles left.

### CVE-2022-24882

FreeRDP is a free implementation of the Remote Desktop Protocol (RDP). In versions prior to 2.7.0, NT LAN Manager (NTLM) authentication does not properly abort when someone provides and empty password value. This issue affects FreeRDP based RDP Server implementations. RDP clients are not affected. The vulnerability is patched in FreeRDP 2.7.0. There are currently no known workarounds.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1.

Cc @lheckemann
Cc @peterhoeg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172485
