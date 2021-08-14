From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: mupdf-1.18.0: 1 advisory [5.5]
Date: Sat, 14 Aug 2021 10:41:17 +0000
Message-ID: <133966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133966
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=mupdf&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mupdf+in%3Apath&type=Code)

* [ ] [CVE-2021-37220](https://nvd.nist.gov/vuln/detail/CVE-2021-37220) CVSSv3=5.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-37220

MuPDF through 1.18.1 has an out-of-bounds write because the cached color converter does not properly consider the maximum key size of a hash table. This can, for example, be seen with crafted "mutool draw" input.

-----
Scanned versions: nixos-21.05: ad6e733d633; nixos-unstable: 4138cbd913f.

Cc @fpletz
Cc @vrthra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133966
