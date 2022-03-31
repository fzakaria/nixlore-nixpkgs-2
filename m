From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: drogon-1.7.4: 1 advisory [8.8]
Date: Thu, 31 Mar 2022 19:50:01 +0000
Message-ID: <166632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166632
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=drogon&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=drogon+in%3Apath&type=Code)

* [ ] [CVE-2022-25297](https://nvd.nist.gov/vuln/detail/CVE-2022-25297) CVSSv3=8.8 (nixos-21.11)

## CVE details

### CVE-2022-25297

This affects the package drogonframework/drogon before 1.7.5. The unsafe handling of file names during upload using HttpFile::save() method may enable attackers to write files to arbitrary locations outside the designated target folder.

-----
Scanned versions: nixos-21.11: efea022d6fe.

Cc @urlordjames

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166632
