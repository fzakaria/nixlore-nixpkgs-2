From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: kitty-0.23.1: 1 advisory [9.8]
Date: Mon, 20 Sep 2021 13:21:26 +0000
Message-ID: <138677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138677
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=kitty&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kitty+in%3Apath&type=Code)

* [ ] [CVE-2016-2563](https://nvd.nist.gov/vuln/detail/CVE-2016-2563) CVSSv3=9.8 (nixos-unstable)

## CVE details

### CVE-2016-2563

Stack-based buffer overflow in the SCP command-line utility in PuTTY before 0.67 and KiTTY 0.66.6.3 and earlier allows remote servers to cause a denial of service (stack memory corruption) or execute arbitrary code via a crafted SCP-SINK file-size response to an SCP download request.

-----
Scanned versions: nixos-unstable: bc9b956714e.

Cc @Luflosi
Cc @rvolosatovs
Cc @tex

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138677
