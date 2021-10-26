From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: couchdb-3.1.1: 1 advisory [7.3]
Date: Tue, 26 Oct 2021 11:56:23 +0000
Message-ID: <142957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142957
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=couchdb&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=couchdb+in%3Apath&type=Code)

* [ ] [CVE-2021-38295](https://nvd.nist.gov/vuln/detail/CVE-2021-38295) CVSSv3=7.3 (nixos-21.05)

## CVE details

### CVE-2021-38295

In Apache CouchDB, a malicious user with permission to create documents in a database is able to attach a HTML attachment to a document. If a CouchDB admin opens that attachment in a browser, e.g. via the CouchDB admin interface Fauxton, any JavaScript code embedded in that HTML attachment will be executed within the security context of that admin. A similar route is available with the already deprecated _show and _list functionality. This privilege escalation vulnerability allows an attacker to add or remove data in any database or make configuration changes. This issue affected Apache CouchDB prior to 3.1.2

-----
Scanned versions: nixos-21.05: 3b1789322fc.

Cc @lostnet

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142957
