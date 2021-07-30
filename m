From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: tor-0.4.5.7: 3 advisories [7.5]
Date: Fri, 30 Jul 2021 19:34:32 +0000
Message-ID: <132160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132160
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=tor&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tor+in%3Apath&type=Code)

* [x] [CVE-2021-34548](https://nvd.nist.gov/vuln/detail/CVE-2021-34548) CVSSv3=7.5 (nixos-21.05, nixos-unstable)
* [x] [CVE-2021-34549](https://nvd.nist.gov/vuln/detail/CVE-2021-34549) CVSSv3=7.5 (nixos-21.05, nixos-unstable)
* [x] [CVE-2021-34550](https://nvd.nist.gov/vuln/detail/CVE-2021-34550) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-34548

An issue was discovered in Tor before 0.4.6.5, aka TROVE-2021-003. An attacker can forge RELAY_END or RELAY_RESOLVED to bypass the intended access control for ending a stream.

### CVE-2021-34549

An issue was discovered in Tor before 0.4.6.5, aka TROVE-2021-005. Hashing is mishandled for certain retrieval of circuit data. Consequently. an attacker can trigger the use of an attacker-chosen circuit ID to cause algorithm inefficiency.

### CVE-2021-34550

An issue was discovered in Tor before 0.4.6.5, aka TROVE-2021-006. The v3 onion service descriptor parsing allows out-of-bounds memory access, and a client crash, via a crafted onion service descriptor

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @joachifm
Cc @phreedom
Cc @prusnak
Cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132160
