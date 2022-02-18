From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: libsixel-1.10.3: 1 advisory [6.5]
Date: Fri, 18 Feb 2022 15:33:53 +0000
Message-ID: <160670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160670
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libsixel&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libsixel+in%3Apath&type=Code)

* [ ] [CVE-2021-45340](https://nvd.nist.gov/vuln/detail/CVE-2021-45340) CVSSv3=6.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-45340

In Libsixel prior to and including v1.10.3, a NULL pointer dereference in the stb_image.h component of libsixel allows attackers to cause a denial of service (DOS) via a crafted PICT file.

-----
Scanned versions: nixos-21.11: 2128d0aa28e; nixos-unstable: 5aaed40d22f.

Cc @vrthra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160670
