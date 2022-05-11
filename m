From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: wasm3-0.5.0: 1 advisory [5.5]
Date: Wed, 11 May 2022 09:35:27 +0000
Message-ID: <172526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172526
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=wasm3&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=wasm3+in%3Apath&type=Code)

* [ ] [CVE-2022-28966](https://nvd.nist.gov/vuln/detail/CVE-2022-28966) CVSSv3=5.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2022-28966

Wasm3 0.5.0 has a heap-based buffer overflow in NewCodePage in m3_code.c (called indirectly from Compile_BranchTable in m3_compile.c).

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1; nixos-unstable: f419dc5763c.

Cc @malbarbo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172526
