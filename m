From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: avahi-0.8: 1 advisory [5.5]
Date: Fri, 30 Jul 2021 19:27:06 +0000
Message-ID: <132105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132105
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=avahi&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=avahi+in%3Apath&type=Code)

* [ ] [CVE-2021-36217](https://nvd.nist.gov/vuln/detail/CVE-2021-36217) CVSSv3=5.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-36217

Avahi 0.8 allows a local denial of service (NULL pointer dereference and daemon crash) against avahi-daemon via the D-Bus interface or a "ping .local" command.

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @globin
Cc @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132105
