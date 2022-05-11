From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: freetype-2.11.0: 3 advisories [9.8]
Date: Wed, 11 May 2022 09:23:43 +0000
Message-ID: <172486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172486
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=freetype&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=freetype+in%3Apath&type=Code)

* [ ] [CVE-2022-27404](https://nvd.nist.gov/vuln/detail/CVE-2022-27404) CVSSv3=9.8 (nixos-21.11)
* [ ] [CVE-2022-27405](https://nvd.nist.gov/vuln/detail/CVE-2022-27405) CVSSv3=7.5 (nixos-21.11)
* [ ] [CVE-2022-27406](https://nvd.nist.gov/vuln/detail/CVE-2022-27406) CVSSv3=7.5 (nixos-21.11)

## CVE details

### CVE-2022-27404

FreeType commit 1e2eb65048f75c64b68708efed6ce904c31f3b2f was discovered to contain a heap buffer overflow via the function sfnt_init_face.

### CVE-2022-27405

FreeType commit 53dfdcd8198d2b3201a23c4bad9190519ba918db was discovered to contain a segmentation violation via the function FNT_Size_Request.

### CVE-2022-27406

FreeType commit 22a0cccb4d9d002f33c1ba7a4b36812c7d4f46b5 was discovered to contain a segmentation violation via the function FT_Request_Size.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1.

Cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172486
