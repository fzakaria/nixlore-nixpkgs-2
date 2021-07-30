From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: openvpn-2.5.2: 1 advisory [7.8]
Date: Fri, 30 Jul 2021 19:34:22 +0000
Message-ID: <132150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132150
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=openvpn&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openvpn+in%3Apath&type=Code)

* [ ] [CVE-2021-3606](https://nvd.nist.gov/vuln/detail/CVE-2021-3606) CVSSv3=7.8 (nixos-unstable)

## CVE details

### CVE-2021-3606

OpenVPN before version 2.5.3 on Windows allows local users to load arbitrary dynamic loadable libraries via an OpenSSL configuration file if present, which allows the user to run arbitrary code with the same privilege level as the main OpenVPN process (openvpn.exe).

-----
Scanned versions: nixos-unstable: 1905f5f2e55.

Cc @peterhoeg
Cc @viric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132150
