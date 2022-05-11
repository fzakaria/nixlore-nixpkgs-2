From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: ncurses-6.2-abi5-compat: 1 advisory [7.1]
Date: Wed, 11 May 2022 09:29:52 +0000
Message-ID: <172512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172512
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=ncurses&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ncurses+in%3Apath&type=Code)

* [ ] [CVE-2022-29458](https://nvd.nist.gov/vuln/detail/CVE-2022-29458) CVSSv3=7.1 (nixos-21.11)

## CVE details

### CVE-2022-29458

ncurses 6.3 before patch 20220416 has an out-of-bounds read and segmentation violation in convert_strings in tinfo/read_entry.c in the terminfo library.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172512
