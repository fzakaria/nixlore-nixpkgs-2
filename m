From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: vyper-0.2.11: 2 advisories [8.8]
Date: Tue, 26 Oct 2021 12:52:37 +0000
Message-ID: <143012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143012
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=vyper&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=vyper+in%3Apath&type=Code)

* [ ] [CVE-2021-41121](https://nvd.nist.gov/vuln/detail/CVE-2021-41121) CVSSv3=8.8 (nixos-21.05)
* [ ] [CVE-2021-41122](https://nvd.nist.gov/vuln/detail/CVE-2021-41122) CVSSv3=4.3 (nixos-21.05)

## CVE details

### CVE-2021-41121

Vyper is a Pythonic Smart Contract Language for the EVM. In affected versions when performing a function call inside a literal struct, there is a memory corruption issue that occurs because of an incorrect pointer to the the top of the stack. This issue has been resolved in version 0.3.0.

### CVE-2021-41122

Vyper is a Pythonic Smart Contract Language for the EVM. In affected versions external functions did not properly validate the bounds of decimal arguments. The can lead to logic errors. This issue has been resolved in version 0.3.0.

-----
Scanned versions: nixos-21.05: 3b1789322fc.

Cc @siraben

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143012
