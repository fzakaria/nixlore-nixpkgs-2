From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: qt-4.8.7: 1 advisory [7.8]
Date: Sat, 14 Aug 2021 10:41:24 +0000
Message-ID: <133971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133971
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=qt&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=qt+in%3Apath&type=Code)

* [ ] [CVE-2020-24742](https://nvd.nist.gov/vuln/detail/CVE-2020-24742) CVSSv3=7.8 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2020-24742

An issue has been fixed in Qt versions 5.14.0 where QPluginLoader attempts to load plugins relative to the working directory, allowing attackers to execute arbitrary code via crafted files.

-----
Scanned versions: nixos-21.05: ad6e733d633; nixos-unstable: 4138cbd913f.

Cc @lovek323
Cc @orivej
Cc @phreedom
Cc @svanderburg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133971
