From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 109: nomad-1.1.6: 1 advisory [8.8]
Date: Tue, 14 Dec 2021 13:59:05 +0000
Message-ID: <150693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150693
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
Scanned versions: nixos-21.11: 573095944e7; nixos-unstable: b0bf5f888d3.

Cc @endocrimes
Cc @kalbasit
Cc @maxeaubrey
Cc @pradeepchhetri
Cc @rushmorem

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150693
