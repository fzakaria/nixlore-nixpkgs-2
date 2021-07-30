From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: libsndfile-1.0.30: 1 advisory [8.8]
Date: Fri, 30 Jul 2021 19:34:08 +0000
Message-ID: <132138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132138
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libsndfile&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libsndfile+in%3Apath&type=Code)

* [ ] [CVE-2021-3246](https://nvd.nist.gov/vuln/detail/CVE-2021-3246) CVSSv3=8.8 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-3246

A heap buffer overflow vulnerability in msadpcm_decode_block of libsndfile 1.0.30 allows attackers to execute arbitrary code via a crafted WAV file.

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132138
