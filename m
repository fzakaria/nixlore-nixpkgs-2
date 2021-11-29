From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: belle-sip-4.5.14: 2 advisories [7.5]
Date: Mon, 29 Nov 2021 14:35:28 +0000
Message-ID: <147858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147858
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=belle-sip&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=belle-sip+in%3Apath&type=Code)

* [ ] [CVE-2021-43610](https://nvd.nist.gov/vuln/detail/CVE-2021-43610) CVSSv3=7.5 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-43611](https://nvd.nist.gov/vuln/detail/CVE-2021-43611) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-43610

Belledonne Belle-sip before 5.0.20 can crash applications such as Linphone via an invalid From header (request URI without a parameter) in an unauthenticated SIP message, a different issue than CVE-2021-33056.

### CVE-2021-43611

Belledonne Belle-sip before 5.0.20 can crash applications such as Linphone via " \ " in the display name of a From header.

-----
Scanned versions: nixos-21.05: 4f37689c8a2; nixos-unstable: 942eb9a335b.

Cc @jluttine

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147858
