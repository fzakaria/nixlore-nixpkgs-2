From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: btrbk-0.29.1: 1 advisory [9.8]
Date: Mon, 20 Sep 2021 13:15:15 +0000
Message-ID: <138651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138651
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=btrbk&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=btrbk+in%3Apath&type=Code)

* [ ] [CVE-2021-38173](https://nvd.nist.gov/vuln/detail/CVE-2021-38173) CVSSv3=9.8 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-38173

Btrbk before 0.31.2 allows command execution because of the mishandling of remote hosts filtering SSH commands using ssh_filter_btrbk.sh in authorized_keys.

-----
Scanned versions: nixos-21.05: 6120ac5cd20; nixos-unstable: bc9b956714e.

Cc @asymmetric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138651
