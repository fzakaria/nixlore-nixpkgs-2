From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: lua-5.4.3: 1 advisory [5.5]
Date: Thu, 14 Apr 2022 18:13:22 +0000
Message-ID: <168674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168674
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=lua&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=lua+in%3Apath&type=Code)

* [ ] [CVE-2021-44647](https://nvd.nist.gov/vuln/detail/CVE-2021-44647) CVSSv3=5.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-44647

Lua 5.4.4 and 5.4.2 are affected by SEGV by type confusion in funcnamefromcode function in ldebug.c which can cause a local denial of service.

-----
Scanned versions: nixos-21.11: a62ce97f92b; nixos-unstable: ff9efb0724d.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168674
