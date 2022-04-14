From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: weechat-3.3: 1 advisory [4.8]
Date: Thu, 14 Apr 2022 18:19:10 +0000
Message-ID: <168693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168693
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=weechat&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=weechat+in%3Apath&type=Code)

* [ ] [CVE-2022-28352](https://nvd.nist.gov/vuln/detail/CVE-2022-28352) CVSSv3=4.8 (nixos-21.11)

## CVE details

### CVE-2022-28352

WeeChat (aka Wee Enhanced Environment for Chat) 3.2 to 3.4 before 3.4.1 does not properly verify the TLS certificate of the server, after certain GnuTLS options are changed, which allows man-in-the-middle attackers to spoof a TLS chat server via an arbitrary certificate. NOTE: this only affects situations where weechat.network.gnutls_ca_system or weechat.network.gnutls_ca_user is changed without a WeeChat restart.

-----
Scanned versions: nixos-21.11: a62ce97f92b.

Cc @lheckemann
Cc @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168693
