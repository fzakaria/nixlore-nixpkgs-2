From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: nomad-0.12.12: 1 advisory [8.8]
Date: Mon, 20 Sep 2021 13:21:36 +0000
Message-ID: <138687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138687
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=nomad&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nomad+in%3Apath&type=Code)

* [ ] [CVE-2021-37218](https://nvd.nist.gov/vuln/detail/CVE-2021-37218) CVSSv3=8.8 (nixos-21.05)

## CVE details

### CVE-2021-37218

HashiCorp Nomad and Nomad Enterprise Raft RPC layer allows non-server agents with a valid certificate signed by the same CA to access server-only functionality, enabling privilege escalation. Fixed in 1.0.10 and 1.1.4.

-----
Scanned versions: nixos-21.05: 6120ac5cd20.

Cc @endocrimes
Cc @pradeepchhetri
Cc @rushmorem

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138687
