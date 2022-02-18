From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: nats-server-2.6.3: 1 advisory [8.8]
Date: Fri, 18 Feb 2022 15:39:33 +0000
Message-ID: <160686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160686
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=nats-server&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nats-server+in%3Apath&type=Code)

* [ ] [CVE-2022-24450](https://nvd.nist.gov/vuln/detail/CVE-2022-24450) CVSSv3=8.8 (nixos-unstable)

## CVE details

### CVE-2022-24450

NATS nats-server before 2.7.2 has Incorrect Access Control. Any authenticated user can obtain the privileges of the System account by misusing the "dynamically provisioned sandbox accounts" feature.

-----
Scanned versions: nixos-unstable: 5aaed40d22f.

Cc @swdunlop

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160686
