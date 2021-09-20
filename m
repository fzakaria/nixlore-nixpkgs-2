From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: wal-g-0.2.21: 1 advisory [7.5]
Date: Mon, 20 Sep 2021 13:21:53 +0000
Message-ID: <138700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138700
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=wal-g&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=wal-g+in%3Apath&type=Code)

* [ ] [CVE-2021-38599](https://nvd.nist.gov/vuln/detail/CVE-2021-38599) CVSSv3=7.5 (nixos-21.05)

## CVE details

### CVE-2021-38599

WAL-G before 1.1, when a non-libsodium build (e.g., one of the official binary releases published as GitHub Releases) is used, silently ignores the libsodium encryption key and uploads cleartext backups. This is arguably a Principle of Least Surprise violation because "the user likely wanted to encrypt all file activity."

-----
Scanned versions: nixos-21.05: 6120ac5cd20.

Cc @kalbasit
Cc @marsam

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138700
