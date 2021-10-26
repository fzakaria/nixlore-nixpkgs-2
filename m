From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: gajim-1.3.2: 1 advisory [7.5]
Date: Tue, 26 Oct 2021 12:03:22 +0000
Message-ID: <142969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142969
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=gajim&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gajim+in%3Apath&type=Code)

* [ ] [CVE-2021-41055](https://nvd.nist.gov/vuln/detail/CVE-2021-41055) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-41055

Gajim 1.2.x and 1.3.x before 1.3.3 allows remote attackers to cause a denial of service (crash) via a crafted XMPP Last Message Correction (XEP-0308) message in multi-user chat, where the message ID equals the correction ID.

-----
Scanned versions: nixos-21.05: 3b1789322fc; nixos-unstable: 34ad3ffe08a.

Cc @7c6f434c
Cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142969
