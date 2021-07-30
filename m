From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: openresty-1.19.3.1: 1 advisory [9.8]
Date: Fri, 30 Jul 2021 19:34:20 +0000
Message-ID: <132148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132148
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=openresty&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openresty+in%3Apath&type=Code)

* [ ] [CVE-2021-23017](https://nvd.nist.gov/vuln/detail/CVE-2021-23017) CVSSv3=9.8 (nixos-unstable)

## CVE details

### CVE-2021-23017

A security issue in nginx resolver was identified, which might allow an attacker who is able to forge UDP packets from the DNS server to cause 1-byte memory overwrite, resulting in worker process crash or potential other impact.

-----
Scanned versions: nixos-unstable: 1905f5f2e55.

Cc @emilazy
Cc @lblasc
Cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132148
