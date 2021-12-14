From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 109: calibre-5.17.0: 1 advisory [7.5]
Date: Tue, 14 Dec 2021 13:53:28 +0000
Message-ID: <150678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150678
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=calibre&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=calibre+in%3Apath&type=Code)

* [ ] [CVE-2021-44686](https://nvd.nist.gov/vuln/detail/CVE-2021-44686) CVSSv3=7.5 (nixos-21.05)

## CVE details

### CVE-2021-44686

calibre before 5.32.0 contains a regular expression that is vulnerable to ReDoS (Regular Expression Denial of Service) in html_preprocess_rules in ebooks/conversion/preprocess.py.

-----
Scanned versions: nixos-21.05: 3b422991781.

Cc @AndersonTorres
Cc @pSub

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150678
