From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: nginx-1.20.2: 1 advisory [7.4]
Date: Thu, 14 Apr 2022 18:13:30 +0000
Message-ID: <168677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168677
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=nginx&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nginx+in%3Apath&type=Code)

* [ ] [CVE-2021-3618](https://nvd.nist.gov/vuln/detail/CVE-2021-3618) CVSSv3=7.4 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-3618

ALPACA is an application layer protocol content confusion attack, exploiting TLS servers implementing different protocols but using compatible certificates, such as multi-domain or wildcard certificates. A MiTM attacker having access to victim's traffic at the TCP/IP layer can redirect traffic from one subdomain to another, resulting in a valid TLS session. This breaks the authentication of TLS and cross-protocol attacks may be possible where the behavior of one protocol service may compromise the other at the application layer.

-----
Scanned versions: nixos-21.11: a62ce97f92b; nixos-unstable: ff9efb0724d.

Cc @7c6f434c
Cc @ajs124
Cc @fpletz
Cc @globin
Cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168677
