From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: wasm3-0.5.0: 1 advisory [7.5]
Date: Mon, 20 Sep 2021 13:21:54 +0000
Message-ID: <138701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138701
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=wasm3&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=wasm3+in%3Apath&type=Code)

* [ ] [CVE-2021-38592](https://nvd.nist.gov/vuln/detail/CVE-2021-38592) CVSSv3=7.5 (nixos-unstable)

## CVE details

### CVE-2021-38592

Wasm3 0.5.0 has a heap-based buffer overflow in op_Const64 (called from EvaluateExpression and m3_LoadModule).

-----
Scanned versions: nixos-unstable: bc9b956714e.

Cc @malbarbo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138701
