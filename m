From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: git-2.33.1: 1 advisory [7.5]
Date: Thu, 31 Mar 2022 19:50:16 +0000
Message-ID: <166638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166638
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=git&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=git+in%3Apath&type=Code)

* [ ] [CVE-2022-24975](https://nvd.nist.gov/vuln/detail/CVE-2022-24975) CVSSv3=7.5 (nixos-21.11)

## CVE details

### CVE-2022-24975

The --mirror documentation for Git through 2.35.1 does not mention the availability of deleted content, aka the "GitBleed" issue. This could present a security risk if information-disclosure auditing processes rely on a clone operation without the --mirror option.

-----
Scanned versions: nixos-21.11: efea022d6fe.

Cc @globin
Cc @primeos
Cc @wmertens

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166638
