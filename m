From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: mediawiki-1.36.3: 3 advisories [6.1]
Date: Mon, 17 Jan 2022 10:23:12 +0000
Message-ID: <155335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155335
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=mediawiki&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mediawiki+in%3Apath&type=Code)

* [ ] [CVE-2021-45472](https://nvd.nist.gov/vuln/detail/CVE-2021-45472) CVSSv3=6.1 (nixos-21.11)
* [ ] [CVE-2021-45474](https://nvd.nist.gov/vuln/detail/CVE-2021-45474) CVSSv3=6.1 (nixos-21.11)
* [ ] [CVE-2021-45471](https://nvd.nist.gov/vuln/detail/CVE-2021-45471) CVSSv3=5.3 (nixos-21.11)

## CVE details

### CVE-2021-45472

In MediaWiki through 1.37, XSS can occur in Wikibase because an external identifier property can have a URL format that includes a $1 formatter substitution marker, and the javascript: URL scheme (among others) can be used.

### CVE-2021-45474

In MediaWiki through 1.37, the Special:ImportFile URI (aka FileImporter) allows XSS, as demonstrated by the clientUrl parameter.

### CVE-2021-45471

In MediaWiki through 1.37, blocked IP addresses are allowed to edit EntitySchema items.

-----
Scanned versions: nixos-21.11: 3ddd960a3b5.

Cc @redvers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155335
