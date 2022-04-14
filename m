From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: xerces-c-3.2.3: 1 advisory [8.1]
Date: Thu, 14 Apr 2022 18:19:12 +0000
Message-ID: <168694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168694
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=xerces-c&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=xerces-c+in%3Apath&type=Code)

* [ ] [CVE-2018-1311](https://nvd.nist.gov/vuln/detail/CVE-2018-1311) CVSSv3=8.1 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2018-1311

The Apache Xerces-C 3.0.0 to 3.2.3 XML parser contains a use-after-free error triggered during the scanning of external DTDs. This flaw has not been addressed in the maintained version of the library and has no current mitigation other than to disable DTD processing. This can be accomplished via the DOM using a standard parser feature, or via SAX using the XERCES_DISABLE_DTD environment variable.

-----
Scanned versions: nixos-21.11: a62ce97f92b; nixos-unstable: ff9efb0724d.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168694
