From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: mongodb-3.4.24: 1 advisory [7.1]
Date: Fri, 18 Feb 2022 15:34:09 +0000
Message-ID: <160677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160677
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=mongodb&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mongodb+in%3Apath&type=Code)

* [ ] [CVE-2021-32036](https://nvd.nist.gov/vuln/detail/CVE-2021-32036) CVSSv3=7.1 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-32036

An authenticated user without any specific authorizations may be able to repeatedly invoke the features command where at a high volume may lead to resource depletion or generate high lock contention. This may result in denial of service and in rare cases could result in id field collisions.

-----
Scanned versions: nixos-21.11: 2128d0aa28e; nixos-unstable: 5aaed40d22f.

Cc @bluescreen303
Cc @cstrahan
Cc @offlinehacker

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160677
