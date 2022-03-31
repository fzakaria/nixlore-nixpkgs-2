From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: cri-o-1.22.1: 1 advisory [8.8]
Date: Thu, 31 Mar 2022 19:44:27 +0000
Message-ID: <166627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166627
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=cri-o&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=cri-o+in%3Apath&type=Code)

* [ ] [CVE-2022-0811](https://nvd.nist.gov/vuln/detail/CVE-2022-0811) CVSSv3=8.8 (nixos-21.11)

## CVE details

### CVE-2022-0811

A flaw was found in CRI-O in the way it set kernel options for a pod. This issue allows anyone with rights to deploy a pod on a Kubernetes cluster that uses the CRI-O runtime to achieve a container escape and arbitrary code execution as root on the cluster node, where the malicious pod was deployed.

-----
Scanned versions: nixos-21.11: efea022d6fe.

Cc @adisbladis
Cc @kalbasit
Cc @saschagrunert
Cc @vdemeester
Cc @zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166627
