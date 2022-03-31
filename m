From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: wavpack-5.4.0: 1 advisory [5.5]
Date: Thu, 31 Mar 2022 20:12:50 +0000
Message-ID: <166706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166706
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=wavpack&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=wavpack+in%3Apath&type=Code)

* [ ] [CVE-2021-44269](https://nvd.nist.gov/vuln/detail/CVE-2021-44269) CVSSv3=5.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-44269

An out of bounds read was found in Wavpack 5.4.0 in processing *.WAV files. This issue triggered in function WavpackPackSamples of file src/pack_utils.c, tainted variable cnt is too large, that makes pointer sptr read beyond heap bound.

-----
Scanned versions: nixos-21.11: efea022d6fe; nixos-unstable: 710fed5a248.

Cc @codyopel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166706
