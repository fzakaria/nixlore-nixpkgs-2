From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: claws-mail-3.17.8: 1 advisory [6.1]
Date: Sat, 14 Aug 2021 10:40:59 +0000
Message-ID: <133948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133948
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=claws-mail&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=claws-mail+in%3Apath&type=Code)

* [ ] [CVE-2021-37746](https://nvd.nist.gov/vuln/detail/CVE-2021-37746) CVSSv3=6.1 (nixos-21.05)

## CVE details

### CVE-2021-37746

textview_uri_security_check in textview.c in Claws Mail before 3.18.0, and Sylpheed through 3.7.0, does not have sufficient link checks before accepting a click.

-----
Scanned versions: nixos-21.05: ad6e733d633.

Cc @ajs124
Cc @fpletz
Cc @globin
Cc @orivej
Cc @oxzi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133948
