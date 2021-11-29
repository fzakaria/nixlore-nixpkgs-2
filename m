From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: calibre-web-0.6.13: 1 advisory [8.8]
Date: Mon, 29 Nov 2021 14:35:35 +0000
Message-ID: <147863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147863
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=calibre-web&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=calibre-web+in%3Apath&type=Code)

* [ ] [CVE-2021-25965](https://nvd.nist.gov/vuln/detail/CVE-2021-25965) CVSSv3=8.8 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-25965

In Calibre-web, versions 0.6.0 to 0.6.13 are vulnerable to Cross-Site Request Forgery (CSRF). By luring an authenticated user to click on a link, an attacker can create a new user role with admin privileges and attacker-controlled credentials, allowing them to take over the application.

-----
Scanned versions: nixos-21.05: 4f37689c8a2; nixos-unstable: 942eb9a335b.

Cc @pborzenkov

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147863
