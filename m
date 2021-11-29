From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: libressl-3.2.7: 1 advisory [5.5]
Date: Mon, 29 Nov 2021 14:59:45 +0000
Message-ID: <147888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147888
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libressl&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libressl+in%3Apath&type=Code)

* [ ] [CVE-2021-41581](https://nvd.nist.gov/vuln/detail/CVE-2021-41581) CVSSv3=5.5 (nixos-unstable)

## CVE details

### CVE-2021-41581

x509_constraints_parse_mailbox in lib/libcrypto/x509/x509_constraints.c in LibreSSL through 3.4.0 has a stack-based buffer over-read. When the input exceeds DOMAIN_PART_MAX_LEN, the buffer lacks '\0' termination.

-----
Scanned versions: nixos-unstable: 942eb9a335b.

Cc @fpletz
Cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147888
