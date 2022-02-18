From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: mastodon-3.4.4: 2 advisories [9.8]
Date: Fri, 18 Feb 2022 15:33:59 +0000
Message-ID: <160673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160673
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=mastodon&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mastodon+in%3Apath&type=Code)

* [x] [CVE-2022-24307](https://nvd.nist.gov/vuln/detail/CVE-2022-24307) CVSSv3=9.8 (nixos-unstable)
* [x] [CVE-2022-0432](https://nvd.nist.gov/vuln/detail/CVE-2022-0432) CVSSv3=6.1 (nixos-unstable)

## CVE details

### CVE-2022-24307

Mastodon before 3.3.2 and 3.4.x before 3.4.6 has incorrect access control because it does not compact incoming signed JSON-LD activities. (JSON-LD signing has been supported since version 1.6.0.)

### CVE-2022-0432

Prototype Pollution in GitHub repository mastodon/mastodon prior to 3.5.0.

-----
Scanned versions: nixos-unstable: 5aaed40d22f.

Cc @erictapen
Cc @happy-river
Cc @petabyteboy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160673
