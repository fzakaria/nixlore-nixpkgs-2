From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: pgbouncer-1.16.0: 1 advisory [8.1]
Date: Mon, 29 Nov 2021 17:39:18 +0000
Message-ID: <147900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147900
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=pgbouncer&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=pgbouncer+in%3Apath&type=Code)

* [ ] [CVE-2021-3935](https://nvd.nist.gov/vuln/detail/CVE-2021-3935) CVSSv3=8.1 (nixos-unstable)

## CVE details

### CVE-2021-3935

When PgBouncer is configured to use "cert" authentication, a man-in-the-middle attacker can inject arbitrary SQL queries when a connection is first established, despite the use of TLS certificate verification and encryption. This flaw affects PgBouncer versions prior to 1.16.1.

-----
Scanned versions: nixos-unstable: 942eb9a335b.

Cc @1000101

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147900
