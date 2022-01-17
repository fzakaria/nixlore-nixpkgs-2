From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: mattermost-5.37.5: 2 advisories [7.5]
Date: Mon, 17 Jan 2022 10:23:09 +0000
Message-ID: <155334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155334
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=mattermost&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mattermost+in%3Apath&type=Code)

* [ ] [CVE-2021-37861](https://nvd.nist.gov/vuln/detail/CVE-2021-37861) CVSSv3=7.5 (nixos-21.11)
* [ ] [CVE-2021-37860](https://nvd.nist.gov/vuln/detail/CVE-2021-37860) CVSSv3=6.1 (nixos-21.11)

## CVE details

### CVE-2021-37861

Mattermost 6.0.2 and earlier fails to sufficiently sanitize user's password in audit logs when user creation fails.

### CVE-2021-37860

Mattermost 5.38 and earlier fails to sufficiently sanitize clipboard contents, which allows a user-assisted attacker to inject arbitrary web script in product deployments that explicitly disable the default CSP.

-----
Scanned versions: nixos-21.11: 3ddd960a3b5.

Cc @fpletz
Cc @ryantm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155334
