From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: vault-1.7.4: 1 advisory [5.4]
Date: Tue, 26 Oct 2021 12:44:48 +0000
Message-ID: <143008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143008
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=vault&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=vault+in%3Apath&type=Code)

* [ ] [CVE-2021-41802](https://nvd.nist.gov/vuln/detail/CVE-2021-41802) CVSSv3=5.4 (nixos-21.05)

## CVE details

### CVE-2021-41802

HashiCorp Vault and Vault Enterprise through 1.7.4 and 1.8.3 allowed a user with write permission to an entity alias ID sharing a mount accessor with another user to acquire this other user’s policies by merging their identities. Fixed in Vault and Vault Enterprise 1.7.5 and 1.8.4.

-----
Scanned versions: nixos-21.05: 3b1789322fc.

Cc @Chili-Man
Cc @lnl7
Cc @offlinehacker
Cc @pradeepchhetri
Cc @rushmorem

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143008
