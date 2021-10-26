From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: libressl-3.2.5: 1 advisory [5.5]
Date: Tue, 26 Oct 2021 12:03:39 +0000
Message-ID: <142983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142983
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libressl&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libressl+in%3Apath&type=Code)

* [ ] [CVE-2021-41581](https://nvd.nist.gov/vuln/detail/CVE-2021-41581) CVSSv3=5.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-41581

x509_constraints_parse_mailbox in lib/libcrypto/x509/x509_constraints.c in LibreSSL through 3.4.0 has a stack-based buffer over-read. When the input exceeds DOMAIN_PART_MAX_LEN, the buffer lacks '\0' termination.

-----
Scanned versions: nixos-21.05: 3b1789322fc; nixos-unstable: 34ad3ffe08a.

Cc @fpletz
Cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142983
