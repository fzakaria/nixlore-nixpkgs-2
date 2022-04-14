From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: mediawiki-1.36.4: 6 advisories [9.8]
Date: Thu, 14 Apr 2022 18:13:25 +0000
Message-ID: <168675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168675
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=mediawiki&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mediawiki+in%3Apath&type=Code)

* [ ] [CVE-2022-28205](https://nvd.nist.gov/vuln/detail/CVE-2022-28205) CVSSv3=9.8 (nixos-21.11)
* [ ] [CVE-2022-28206](https://nvd.nist.gov/vuln/detail/CVE-2022-28206) CVSSv3=9.8 (nixos-21.11)
* [ ] [CVE-2022-28209](https://nvd.nist.gov/vuln/detail/CVE-2022-28209) CVSSv3=9.8 (nixos-21.11)
* [ ] [CVE-2021-45472](https://nvd.nist.gov/vuln/detail/CVE-2021-45472) CVSSv3=6.1 (nixos-21.11)
* [ ] [CVE-2021-45474](https://nvd.nist.gov/vuln/detail/CVE-2021-45474) CVSSv3=6.1 (nixos-21.11)
* [ ] [CVE-2021-45471](https://nvd.nist.gov/vuln/detail/CVE-2021-45471) CVSSv3=5.3 (nixos-21.11)

## CVE details

### CVE-2022-28205

An issue was discovered in MediaWiki through 1.37.1. The CentralAuth extension mishandles a ttl issue for groups expiring in the future.

### CVE-2022-28206

An issue was discovered in MediaWiki through 1.37.1. ImportPlanValidator.php in the FileImporter extension mishandles the check for edit rights.

### CVE-2022-28209

An issue was discovered in Mediawiki through 1.37.1. The check for the override-antispoof permission in the AntiSpoof extension is incorrect.

### CVE-2021-45472

In MediaWiki through 1.37, XSS can occur in Wikibase because an external identifier property can have a URL format that includes a $1 formatter substitution marker, and the javascript: URL scheme (among others) can be used.

### CVE-2021-45474

In MediaWiki through 1.37, the Special:ImportFile URI (aka FileImporter) allows XSS, as demonstrated by the clientUrl parameter.

### CVE-2021-45471

In MediaWiki through 1.37, blocked IP addresses are allowed to edit EntitySchema items.

-----
Scanned versions: nixos-21.11: a62ce97f92b.

Cc @redvers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168675
