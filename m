From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: putty-0.74: 1 advisory [8.1]
Date: Fri, 30 Jul 2021 19:34:26 +0000
Message-ID: <132153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132153
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=putty&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=putty+in%3Apath&type=Code)

* [ ] [CVE-2021-36367](https://nvd.nist.gov/vuln/detail/CVE-2021-36367) CVSSv3=8.1 (nixos-unstable)

## CVE details

### CVE-2021-36367

PuTTY through 0.75 proceeds with establishing an SSH session even if it has never sent a substantive authentication response. This makes it easier for an attacker-controlled SSH server to present a later spoofed authentication prompt (that the attacker can use to capture credential data, and use that data for purposes that are undesired by the client user).

-----
Scanned versions: nixos-unstable: 1905f5f2e55.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132153
