From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: aspell-0.60.8: 1 advisory [7.8]
Date: Fri, 30 Jul 2021 19:27:05 +0000
Message-ID: <132104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132104
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=aspell&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=aspell+in%3Apath&type=Code)

* [ ] [CVE-2019-25051](https://nvd.nist.gov/vuln/detail/CVE-2019-25051) CVSSv3=7.8 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2019-25051

objstack in GNU Aspell 0.60.8 has a heap-based buffer overflow in acommon::ObjStack::dup_top (called from acommon::StringMap::add and acommon::Config::lookup_list).

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132104
