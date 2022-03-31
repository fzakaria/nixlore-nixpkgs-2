From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: edk2-202202: 1 advisory [9.8]
Date: Thu, 31 Mar 2022 19:50:06 +0000
Message-ID: <166634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166634
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=edk2&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=edk2+in%3Apath&type=Code)

* [ ] [CVE-2021-38578](https://nvd.nist.gov/vuln/detail/CVE-2021-38578) CVSSv3=9.8 (nixos-unstable)

## CVE details

### CVE-2021-38578

Existing CommBuffer checks in SmmEntryPoint will not catch underflow when computing BufferSize.

-----
Scanned versions: nixos-unstable: 710fed5a248.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166634
