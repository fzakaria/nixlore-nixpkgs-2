From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: gpac-1.0.1: 1 advisory [5.5]
Date: Sat, 14 Aug 2021 10:41:08 +0000
Message-ID: <133957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133957
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=gpac&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gpac+in%3Apath&type=Code)

* [ ] [CVE-2021-36584](https://nvd.nist.gov/vuln/detail/CVE-2021-36584) CVSSv3=5.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-36584

An issue was discovered in GPAC 1.0.1. There is a heap-based buffer overflow in the function gp_rtp_builder_do_tx3g function in ietf/rtp_pck_3gpp.c, as demonstrated by MP4Box. This can cause a denial of service (DOS).

-----
Scanned versions: nixos-21.05: ad6e733d633; nixos-unstable: 4138cbd913f.

Cc @bluescreen303
Cc @mgdelacroix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133957
