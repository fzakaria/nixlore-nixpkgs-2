From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: imagemagick-6.9.12-19: 1 advisory [4.4]
Date: Tue, 26 Oct 2021 12:03:30 +0000
Message-ID: <142976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142976
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=imagemagick&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=imagemagick+in%3Apath&type=Code)

* [x] [CVE-2021-39212](https://nvd.nist.gov/vuln/detail/CVE-2021-39212) CVSSv3=4.4 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-39212

ImageMagick is free software delivered as a ready-to-run binary distribution or as source code that you may use, copy, modify, and distribute in both open and proprietary applications. In affected versions and in certain cases, Postscript files could be read and written when specifically excluded by a `module` policy in `policy.xml`. ex. <policy domain="module" rights="none" pattern="PS" />. The issue has been resolved in ImageMagick 7.1.0-7 and in 6.9.12-22. Fortunately, in the wild, few users utilize the `module` policy and instead use the `coder` policy that is also our workaround recommendation: <policy domain="coder" rights="none" pattern="{PS,EPI,EPS,EPSF,EPSI}" />.

-----
Scanned versions: nixos-21.05: 3b1789322fc; nixos-unstable: 34ad3ffe08a.

Cc @erictapen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142976
