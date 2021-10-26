From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: kubernetes-1.21.1: 1 advisory [8.1]
Date: Tue, 26 Oct 2021 12:03:35 +0000
Message-ID: <142980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142980
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=kubernetes&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kubernetes+in%3Apath&type=Code)

* [ ] [CVE-2021-25741](https://nvd.nist.gov/vuln/detail/CVE-2021-25741) CVSSv3=8.1 (nixos-21.05)

## CVE details

### CVE-2021-25741

A security issue was discovered in Kubernetes where a user may be able to create a container with subpath volume mounts to access files & directories outside of the volume, including on the host filesystem.

-----
Scanned versions: nixos-21.05: 3b1789322fc.

Cc @johanot
Cc @offlinehacker
Cc @saschagrunert

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142980
