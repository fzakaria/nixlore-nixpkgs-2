From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: telegram-desktop-2.7.5: 1 advisory [5.3]
Date: Fri, 30 Jul 2021 19:34:31 +0000
Message-ID: <132159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132159
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=telegram-desktop&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=telegram-desktop+in%3Apath&type=Code)

* [x] [CVE-2021-36769](https://nvd.nist.gov/vuln/detail/CVE-2021-36769) CVSSv3=5.3 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-36769

A reordering issue exists in Telegram before 7.8.1 for Android, Telegram before 7.8.3 for iOS, and Telegram Desktop before 2.8.8. An attacker can cause the server to receive messages in a different order than they were sent a client.

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @abbradar
Cc @oxalica
Cc @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132159
