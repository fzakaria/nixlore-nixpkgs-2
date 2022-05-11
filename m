From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: qemu-6.1.1: 2 advisories [8.8]
Date: Wed, 11 May 2022 09:35:03 +0000
Message-ID: <172518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172518
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=qemu&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=qemu+in%3Apath&type=Code)

* [x] [CVE-2021-4207](https://nvd.nist.gov/vuln/detail/CVE-2021-4207) CVSSv3=8.8 (nixos-21.11)
* [x] [CVE-2021-4206](https://nvd.nist.gov/vuln/detail/CVE-2021-4206) CVSSv3=8.2 (nixos-21.11)

## CVE details

### CVE-2021-4207

A flaw was found in the QXL display device emulation in QEMU. A double fetch of guest controlled values `cursor->header.width` and `cursor->header.height` can lead to the allocation of a small cursor object followed by a subsequent heap-based buffer overflow. A malicious privileged guest user could use this flaw to crash the QEMU process on the host or potentially execute arbitrary code within the context of the QEMU process.

### CVE-2021-4206

A flaw was found in the QXL display device emulation in QEMU. An integer overflow in the cursor_alloc() function can lead to the allocation of a small cursor object followed by a subsequent heap-based buffer overflow. This flaw allows a malicious privileged guest user to crash the QEMU process on the host or potentially execute arbitrary code within the context of the QEMU process.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1.

Cc @alyssais
Cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172518
