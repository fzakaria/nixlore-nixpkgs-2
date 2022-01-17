From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: teeworlds-0.7.5: 1 advisory [7.8]
Date: Mon, 17 Jan 2022 10:28:48 +0000
Message-ID: <155352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155352
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=teeworlds&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=teeworlds+in%3Apath&type=Code)

* [ ] [CVE-2021-43518](https://nvd.nist.gov/vuln/detail/CVE-2021-43518) CVSSv3=7.8 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-43518

Teeworlds up to and including 0.7.5 is vulnerable to Buffer Overflow. A map parser does not validate m_Channels value coming from a map file, leading to a buffer overflow. A malicious server may offer a specially crafted map that will overwrite client's stack causing denial of service or code execution.

-----
Scanned versions: nixos-21.11: 3ddd960a3b5; nixos-unstable: 5aaed40d22f.

Cc @astsmtl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155352
