From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 109: vault-1.8.4: 1 advisory [9.1]
Date: Tue, 14 Dec 2021 14:04:39 +0000
Message-ID: <150708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150708
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=vault&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=vault+in%3Apath&type=Code)

* [ ] [CVE-2021-43998](https://nvd.nist.gov/vuln/detail/CVE-2021-43998) CVSSv3=9.1 (nixos-21.11)

## CVE details

### CVE-2021-43998

HashiCorp Vault and Vault Enterprise 0.11.0 up to 1.7.5 and 1.8.4 templated ACL policies would always match the first-created entity alias if multiple entity aliases exist for a specified entity and mount combination, potentially resulting in incorrect policy enforcement. Fixed in Vault and Vault Enterprise 1.7.6, 1.8.5, and 1.9.0.

-----
Scanned versions: nixos-21.11: 573095944e7.

Cc @Chili-Man
Cc @kalbasit
Cc @lnl7
Cc @offlinehacker
Cc @pradeepchhetri
Cc @rushmorem

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150708
