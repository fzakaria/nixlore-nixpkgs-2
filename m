From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: libtpms-0.8.2: 1 advisory [6.5]
Date: Tue, 26 Oct 2021 12:44:31 +0000
Message-ID: <142991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142991
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libtpms&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libtpms+in%3Apath&type=Code)

* [ ] [CVE-2021-3746](https://nvd.nist.gov/vuln/detail/CVE-2021-3746) CVSSv3=6.5 (nixos-21.05)

## CVE details

### CVE-2021-3746

A flaw was found in the libtpms code that may cause access beyond the boundary of internal buffers. The vulnerability is triggered by specially-crafted TPM2 command packets that then trigger the issue when the state of the TPM2's volatile state is written. The highest threat from this vulnerability is to system availability. This issue affects libtpms versions before 0.8.5, before 0.7.9 and before 0.6.6.

-----
Scanned versions: nixos-21.05: 3b1789322fc.

Cc @baloo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142991
