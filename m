From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: tinyxml-2-6.0.0: 1 advisory [7.5]
Date: Tue, 26 Oct 2021 12:44:47 +0000
Message-ID: <143007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143007
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=tinyxml&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tinyxml+in%3Apath&type=Code)

* [ ] [CVE-2021-42260](https://nvd.nist.gov/vuln/detail/CVE-2021-42260) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-42260

TinyXML through 2.6.2 has an infinite loop in TiXmlParsingData::Stamp in tinyxmlparser.cpp via the TIXML_UTF_LEAD_0 case. It can be triggered by a crafted XML message and leads to a denial of service.

-----
Scanned versions: nixos-21.05: 3b1789322fc; nixos-unstable: 34ad3ffe08a.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143007
