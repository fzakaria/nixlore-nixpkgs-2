From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: navidrome-0.47.0: 1 advisory [6.5]
Date: Fri, 18 Feb 2022 15:39:35 +0000
Message-ID: <160687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160687
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=navidrome&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=navidrome+in%3Apath&type=Code)

* [ ] [CVE-2022-23857](https://nvd.nist.gov/vuln/detail/CVE-2022-23857) CVSSv3=6.5 (nixos-unstable)

## CVE details

### CVE-2022-23857

model/criteria/criteria.go in Navidrome before 0.47.5 is vulnerable to SQL injection attacks when processing crafted Smart Playlists. An authenticated user could abuse this to extract arbitrary data from the database, including the user table (which contains sensitive information such as the users' encrypted passwords).

-----
Scanned versions: nixos-unstable: 5aaed40d22f.

Cc @aciceri

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160687
