From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: HedgeDoc-1.8.2: 1 advisory [6.1]
Date: Mon, 20 Sep 2021 13:15:10 +0000
Message-ID: <138646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138646
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=HedgeDoc&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=HedgeDoc+in%3Apath&type=Code)

* [ ] [CVE-2021-39175](https://nvd.nist.gov/vuln/detail/CVE-2021-39175) CVSSv3=6.1 (nixos-unstable)

## CVE details

### CVE-2021-39175

HedgeDoc is a platform to write and share markdown. In versions prior to 1.9.0, an unauthenticated attacker can inject arbitrary JavaScript into the speaker-notes of the slide-mode feature by embedding an iframe hosting the malicious code into the slides or by embedding the HedgeDoc instance into another page. The problem is patched in version 1.9.0. There are no known workarounds aside from upgrading.

-----
Scanned versions: nixos-unstable: bc9b956714e.

Cc @globin
Cc @ma27
Cc @willibutz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138646
