From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: busybox-1.35.0: 1 advisory [9.8]
Date: Wed, 11 May 2022 09:22:00 +0000
Message-ID: <172477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172477
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=busybox&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=busybox+in%3Apath&type=Code)

* [ ] [CVE-2022-28391](https://nvd.nist.gov/vuln/detail/CVE-2022-28391) CVSSv3=9.8 (nixos-unstable)

## CVE details

### CVE-2022-28391

BusyBox through 1.35.0 allows remote attackers to execute arbitrary code if netstat is used to print a DNS PTR record's value to a VT compatible terminal. Alternatively, the attacker could choose to change the terminal's colors.

-----
Scanned versions: nixos-unstable: f419dc5763c.

Cc @TethysSvensson
Cc @alyssais

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172477
