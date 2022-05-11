From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: chafa-1.8.0: 1 advisory [5.5]
Date: Wed, 11 May 2022 09:22:02 +0000
Message-ID: <172478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172478
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=chafa&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=chafa+in%3Apath&type=Code)

* [ ] [CVE-2022-1507](https://nvd.nist.gov/vuln/detail/CVE-2022-1507) CVSSv3=5.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2022-1507

chafa: NULL Pointer Dereference in function gif_internal_decode_frame at libnsgif.c:599 allows attackers to cause a denial of service (crash) via a crafted input file. in GitHub repository hpjansson/chafa prior to 1.10.2. chafa: NULL Pointer Dereference in function gif_internal_decode_frame at libnsgif.c:599 allows attackers to cause a denial of service (crash) via a crafted input file.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1; nixos-unstable: f419dc5763c.

Cc @mogorman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172478
