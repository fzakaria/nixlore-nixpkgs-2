From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: weechat-3.1: 1 advisory [7.5]
Date: Mon, 20 Sep 2021 13:21:55 +0000
Message-ID: <138702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138702
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=weechat&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=weechat+in%3Apath&type=Code)

* [ ] [CVE-2021-40516](https://nvd.nist.gov/vuln/detail/CVE-2021-40516) CVSSv3=7.5 (nixos-21.05)

## CVE details

### CVE-2021-40516

WeeChat before 3.2.1 allows remote attackers to cause a denial of service (crash) via a crafted WebSocket frame that trigger an out-of-bounds read in plugins/relay/relay-websocket.c in the Relay plugin.

-----
Scanned versions: nixos-21.05: 6120ac5cd20.

Cc @lheckemann
Cc @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138702
