From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: maddy-0.5.2: 1 advisory [8.8]
Date: Thu, 31 Mar 2022 20:01:25 +0000
Message-ID: <166668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166668
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=maddy&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=maddy+in%3Apath&type=Code)

* [ ] [CVE-2022-24732](https://nvd.nist.gov/vuln/detail/CVE-2022-24732) CVSSv3=8.8 (nixos-21.11)

## CVE details

### CVE-2022-24732

Maddy Mail Server is an open source SMTP compatible email server. Versions of maddy prior to 0.5.4 do not implement password expiry or account expiry checking when authenticating using PAM. Users are advised to upgrade. Users unable to upgrade should manually remove expired accounts via existing filtering mechanisms.

-----
Scanned versions: nixos-21.11: efea022d6fe.

Cc @NickCao
Cc @kalbasit

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166668
