From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: imagemagick-6.9.12-26: 2 advisories [7.5]
Date: Thu, 31 Mar 2022 19:55:54 +0000
Message-ID: <166654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166654
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=imagemagick&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=imagemagick+in%3Apath&type=Code)

* [ ] [CVE-2021-3610](https://nvd.nist.gov/vuln/detail/CVE-2021-3610) CVSSv3=7.5 (nixos-21.11, nixos-unstable)
* [ ] [CVE-2021-3596](https://nvd.nist.gov/vuln/detail/CVE-2021-3596) CVSSv3=6.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-3610

A heap-based buffer overflow vulnerability was found in ImageMagick in versions prior to 7.0.11-14 in ReadTIFFImage() in coders/tiff.c. This issue is due to an incorrect setting of the pixel array size, which can lead to a crash and segmentation fault.

### CVE-2021-3596

A NULL pointer dereference flaw was found in ImageMagick in versions prior to 7.0.10-31 in ReadSVGImage() in coders/svg.c. This issue is due to not checking the return value from libxml2's xmlCreatePushParserCtxt() and uses the value directly, which leads to a crash and segmentation fault.

-----
Scanned versions: nixos-21.11: efea022d6fe; nixos-unstable: 710fed5a248.

Cc @erictapen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166654
