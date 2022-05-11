From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: tcpreplay-4.4.1: 2 advisories [7.8]
Date: Wed, 11 May 2022 09:35:17 +0000
Message-ID: <172523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172523
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=tcpreplay&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tcpreplay+in%3Apath&type=Code)

* [ ] [CVE-2022-27416](https://nvd.nist.gov/vuln/detail/CVE-2022-27416) CVSSv3=7.8 (nixos-unstable)
* [ ] [CVE-2022-27418](https://nvd.nist.gov/vuln/detail/CVE-2022-27418) CVSSv3=7.8 (nixos-unstable)

## CVE details

### CVE-2022-27416

Tcpreplay v4.4.1 was discovered to contain a double-free via __interceptor_free.

### CVE-2022-27418

Tcpreplay v4.4.1 has a heap-based buffer overflow in do_checksum_math at /tcpedit/checksum.c.

-----
Scanned versions: nixos-unstable: f419dc5763c.

Cc @proteansec

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172523
