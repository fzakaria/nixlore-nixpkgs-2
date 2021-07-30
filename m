From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: linuxptp-3.1: 2 advisories [8.8]
Date: Fri, 30 Jul 2021 19:34:09 +0000
Message-ID: <132139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132139
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=linuxptp&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=linuxptp+in%3Apath&type=Code)

* [ ] [CVE-2021-3570](https://nvd.nist.gov/vuln/detail/CVE-2021-3570) CVSSv3=8.8 (nixos-unstable)
* [ ] [CVE-2021-3571](https://nvd.nist.gov/vuln/detail/CVE-2021-3571) CVSSv3=7.1 (nixos-unstable)

## CVE details

### CVE-2021-3570

A flaw was found in the ptp4l program of the linuxptp package. A missing length check when forwarding a PTP message between ports allows a remote attacker to cause an information leak, crash, or potentially remote code execution. The highest threat from this vulnerability is to data confidentiality and integrity as well as system availability. This flaw affects linuxptp versions before 3.1.1, before 2.0.1, before 1.9.3, before 1.8.1, before 1.7.1, before 1.6.1 and before 1.5.1.

### CVE-2021-3571

A flaw was found in the ptp4l program of the linuxptp package. When ptp4l is operating on a little-endian architecture as a PTP transparent clock, a remote attacker could send a crafted one-step sync message to cause an information leak or crash. The highest threat from this vulnerability is to data confidentiality and system availability. This flaw affects linuxptp versions before 3.1.1 and before 2.0.1.

-----
Scanned versions: nixos-unstable: 1905f5f2e55.

Cc @markuskowa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132139
