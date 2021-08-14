From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: asterisk-16.17.0: 2 advisories [7.5]
Date: Sat, 14 Aug 2021 10:40:55 +0000
Message-ID: <133944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133944
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=asterisk&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=asterisk+in%3Apath&type=Code)

* [ ] [CVE-2021-32558](https://nvd.nist.gov/vuln/detail/CVE-2021-32558) CVSSv3=7.5 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-31878](https://nvd.nist.gov/vuln/detail/CVE-2021-31878) CVSSv3=6.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-32558

An issue was discovered in Sangoma Asterisk 13.x before 13.38.3, 16.x before 16.19.1, 17.x before 17.9.4, and 18.x before 18.5.1, and Certified Asterisk before 16.8-cert10. If the IAX2 channel driver receives a packet that contains an unsupported media format, a crash can occur.

### CVE-2021-31878

An issue was discovered in PJSIP in Asterisk before 16.19.1 and before 18.5.1. To exploit, a re-INVITE without SDP must be received after Asterisk has sent a BYE request.

-----
Scanned versions: nixos-21.05: ad6e733d633; nixos-unstable: 4138cbd913f.

Cc @DerTim1
Cc @auntieNeo
Cc @yorickvp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133944
