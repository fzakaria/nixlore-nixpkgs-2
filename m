From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: mattermost-5.32.1: 1 advisory [6.1]
Date: Tue, 26 Oct 2021 12:44:33 +0000
Message-ID: <142993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142993
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=mattermost&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mattermost+in%3Apath&type=Code)

* [ ] [CVE-2021-37860](https://nvd.nist.gov/vuln/detail/CVE-2021-37860) CVSSv3=6.1 (nixos-21.05)

## CVE details

### CVE-2021-37860

Mattermost 5.38 and earlier fails to sufficiently sanitize clipboard contents, which allows a user-assisted attacker to inject arbitrary web script in product deployments that explicitly disable the default CSP.

-----
Scanned versions: nixos-21.05: 3b1789322fc.

Cc @fpletz
Cc @ryantm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142993
