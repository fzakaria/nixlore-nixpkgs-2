From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: graylog-3.3.16: 2 advisories [9.8]
Date: Mon, 17 Jan 2022 10:22:56 +0000
Message-ID: <155328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155328
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=graylog&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=graylog+in%3Apath&type=Code)

* [ ] [CVE-2021-37759](https://nvd.nist.gov/vuln/detail/CVE-2021-37759) CVSSv3=9.8 (nixos-21.11, nixos-unstable)
* [ ] [CVE-2021-37760](https://nvd.nist.gov/vuln/detail/CVE-2021-37760) CVSSv3=9.8 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-37759

A Session ID leak in the DEBUG log file in Graylog before 4.1.2 allows attackers to escalate privileges (to the access level of the leaked session ID).

### CVE-2021-37760

A Session ID leak in the audit log in Graylog before 4.1.2 allows attackers to escalate privileges (to the access level of the leaked session ID).

-----
Scanned versions: nixos-21.11: 3ddd960a3b5; nixos-unstable: 5aaed40d22f.

Cc @fadenb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155328
