From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: libspf2-1.2.10: 1 advisory [9.8]
Date: Mon, 20 Sep 2021 13:21:32 +0000
Message-ID: <138683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138683
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libspf2&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libspf2+in%3Apath&type=Code)

* [ ] [CVE-2021-20314](https://nvd.nist.gov/vuln/detail/CVE-2021-20314) CVSSv3=9.8 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-20314

Stack buffer overflow in libspf2 versions below 1.2.11 when processing certain SPF macros can lead to Denial of service and potentially code execution via malicious crafted SPF explanation messages.

-----
Scanned versions: nixos-21.05: 6120ac5cd20; nixos-unstable: bc9b956714e.

Cc @pacien

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138683
