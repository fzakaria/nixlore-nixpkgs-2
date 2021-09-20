From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: haproxy-2.3.13: 1 advisory [7.5]
Date: Mon, 20 Sep 2021 13:15:41 +0000
Message-ID: <138673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138673
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=haproxy&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=haproxy+in%3Apath&type=Code)

* [ ] [CVE-2021-40346](https://nvd.nist.gov/vuln/detail/CVE-2021-40346) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-40346

An integer overflow exists in HAProxy 2.0 through 2.5 in htx_add_header that can be exploited to perform an HTTP request smuggling attack, allowing an attacker to bypass all configured http-request HAProxy ACLs and possibly other ACLs.

-----
Scanned versions: nixos-21.05: 6120ac5cd20; nixos-unstable: bc9b956714e.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138673
