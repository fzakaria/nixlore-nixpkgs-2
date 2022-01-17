From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: ghostscript-9.53.3: 2 advisories [5.5]
Date: Mon, 17 Jan 2022 10:17:35 +0000
Message-ID: <155319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155319
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=ghostscript&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ghostscript+in%3Apath&type=Code)

* [ ] [CVE-2021-45944](https://nvd.nist.gov/vuln/detail/CVE-2021-45944) CVSSv3=5.5 (nixos-21.11, nixos-unstable)
* [ ] [CVE-2021-45949](https://nvd.nist.gov/vuln/detail/CVE-2021-45949) CVSSv3=5.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-45944

Ghostscript GhostPDL 9.50 through 9.53.3 has a use-after-free in sampled_data_sample (called from sampled_data_continue and interp).

### CVE-2021-45949

Ghostscript GhostPDL 9.50 through 9.54.0 has a heap-based buffer overflow in sampled_data_finish (called from sampled_data_continue and interp).

-----
Scanned versions: nixos-21.11: 3ddd960a3b5; nixos-unstable: 5aaed40d22f.

Cc @viric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155319
