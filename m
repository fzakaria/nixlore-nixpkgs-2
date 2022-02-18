From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: jenkins-2.319.1: 2 advisories [7.5]
Date: Fri, 18 Feb 2022 15:28:38 +0000
Message-ID: <160662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160662
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=jenkins&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=jenkins+in%3Apath&type=Code)

* [ ] [CVE-2022-0538](https://nvd.nist.gov/vuln/detail/CVE-2022-0538) CVSSv3=7.5 (nixos-unstable)
* [ ] [CVE-2022-20612](https://nvd.nist.gov/vuln/detail/CVE-2022-20612) CVSSv3=4.3 (nixos-unstable)

## CVE details

### CVE-2022-0538

Jenkins 2.333 and earlier, LTS 2.319.2 and earlier defines custom XStream converters that have not been updated to apply the protections for the vulnerability CVE-2021-43859 and allow unconstrained resource usage.

### CVE-2022-20612

A cross-site request forgery (CSRF) vulnerability in Jenkins 2.329 and earlier, LTS 2.319.1 and earlier allows attackers to trigger build of job without parameters when no security realm is set.

-----
Scanned versions: nixos-unstable: 5aaed40d22f.

Cc @coreyoconnor
Cc @earldouglas
Cc @fpletz
Cc @nequissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160662
