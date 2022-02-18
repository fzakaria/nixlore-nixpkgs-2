From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: keycloak-15.1.0: 1 advisory [8.8]
Date: Fri, 18 Feb 2022 15:28:40 +0000
Message-ID: <160663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160663
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=keycloak&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=keycloak+in%3Apath&type=Code)

* [ ] [CVE-2021-4133](https://nvd.nist.gov/vuln/detail/CVE-2021-4133) CVSSv3=8.8 (nixos-unstable)

## CVE details

### CVE-2021-4133

A flaw was found in Keycloak in versions from 12.0.0 and before 15.1.1 which allows an attacker with any existing user account to create new default user accounts via the administrative REST API even when new user registration is disabled.

-----
Scanned versions: nixos-unstable: 5aaed40d22f.

Cc @ngerstle
Cc @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160663
