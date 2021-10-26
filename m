From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: mattermost-5.37.2: 1 advisory [6.1]
Date: Tue, 26 Oct 2021 12:44:34 +0000
Message-ID: <142994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142994
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=mattermost&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mattermost+in%3Apath&type=Code)

* [ ] [CVE-2021-37860](https://nvd.nist.gov/vuln/detail/CVE-2021-37860) CVSSv3=6.1 (nixos-unstable)

## CVE details

### CVE-2021-37860

Mattermost 5.38 and earlier fails to sufficiently sanitize clipboard contents, which allows a user-assisted attacker to inject arbitrary web script in product deployments that explicitly disable the default CSP.

-----
Scanned versions: nixos-unstable: 34ad3ffe08a.

Cc @fpletz
Cc @ryantm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142994
