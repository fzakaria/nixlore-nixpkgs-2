From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: openvswitch-2.14.2: 1 advisory [5.5]
Date: Fri, 30 Jul 2021 19:34:22 +0000
Message-ID: <132151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132151
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=openvswitch&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openvswitch+in%3Apath&type=Code)

* [ ] [CVE-2021-36980](https://nvd.nist.gov/vuln/detail/CVE-2021-36980) CVSSv3=5.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-36980

Open vSwitch (aka openvswitch) 2.11.0 through 2.15.0 has a use-after-free in decode_NXAST_RAW_ENCAP (called from ofpact_decode and ofpacts_decode) during the decoding of a RAW_ENCAP action.

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @kmcopper
Cc @netixx

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132151
