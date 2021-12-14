From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 109: nomad-1.0.9: 1 advisory [8.8]
Date: Tue, 14 Dec 2021 13:54:00 +0000
Message-ID: <150691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150691
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=nomad&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nomad+in%3Apath&type=Code)

* [ ] [CVE-2021-43415](https://nvd.nist.gov/vuln/detail/CVE-2021-43415) CVSSv3=8.8 (nixos-21.05)

## CVE details

### CVE-2021-43415

HashiCorp Nomad and Nomad Enterprise up to 1.0.13, 1.1.7, and 1.2.0, with the QEMU task driver enabled, allowed authenticated users with job submission capabilities to bypass the configured allowed image paths. Fixed in 1.0.14, 1.1.8, and 1.2.1.

-----
Scanned versions: nixos-21.05: 3b422991781.

Cc @endocrimes
Cc @pradeepchhetri
Cc @rushmorem

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150691
