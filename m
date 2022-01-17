From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: wasm3-0.5.0: 3 advisories [5.5]
Date: Mon, 17 Jan 2022 10:28:55 +0000
Message-ID: <155355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155355
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=wasm3&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=wasm3+in%3Apath&type=Code)

* [ ] [CVE-2021-45929](https://nvd.nist.gov/vuln/detail/CVE-2021-45929) CVSSv3=5.5 (nixos-21.11, nixos-unstable)
* [ ] [CVE-2021-45946](https://nvd.nist.gov/vuln/detail/CVE-2021-45946) CVSSv3=5.5 (nixos-21.11, nixos-unstable)
* [ ] [CVE-2021-45947](https://nvd.nist.gov/vuln/detail/CVE-2021-45947) CVSSv3=5.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-45929

Wasm3 0.5.0 has an out-of-bounds write in CompileBlock (called from CompileElseBlock and Compile_If).

### CVE-2021-45946

Wasm3 0.5.0 has an out-of-bounds write in CompileBlock (called from Compile_LoopOrBlock and CompileBlockStatements).

### CVE-2021-45947

Wasm3 0.5.0 has an out-of-bounds write in Runtime_Release (called from EvaluateExpression and InitDataSegments).

-----
Scanned versions: nixos-21.11: 3ddd960a3b5; nixos-unstable: 5aaed40d22f.

Cc @malbarbo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155355
