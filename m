From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: nomad-1.0.13: 1 advisory [8.8]
Date: Mon, 17 Jan 2022 10:23:20 +0000
Message-ID: <155339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155339
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=nomad&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nomad+in%3Apath&type=Code)

* [ ] [CVE-2021-43415](https://nvd.nist.gov/vuln/detail/CVE-2021-43415) CVSSv3=8.8 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-43415

HashiCorp Nomad and Nomad Enterprise up to 1.0.13, 1.1.7, and 1.2.0, with the QEMU task driver enabled, allowed authenticated users with job submission capabilities to bypass the configured allowed image paths. Fixed in 1.0.14, 1.1.8, and 1.2.1.

-----
Scanned versions: nixos-21.11: 3ddd960a3b5; nixos-unstable: 5aaed40d22f.

Cc @endocrimes
Cc @maxeaubrey
Cc @pradeepchhetri
Cc @rushmorem
Cc @techknowlogick

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155339
