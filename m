From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: kubernetes-1.22.1: 3 advisories [4.3]
Date: Mon, 20 Sep 2021 13:21:27 +0000
Message-ID: <138678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138678
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=kubernetes&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kubernetes+in%3Apath&type=Code)

* [ ] [CVE-2020-2307](https://nvd.nist.gov/vuln/detail/CVE-2020-2307) CVSSv3=4.3 (nixos-unstable)
* [ ] [CVE-2020-2308](https://nvd.nist.gov/vuln/detail/CVE-2020-2308) CVSSv3=4.3 (nixos-unstable)
* [ ] [CVE-2020-2309](https://nvd.nist.gov/vuln/detail/CVE-2020-2309) CVSSv3=4.3 (nixos-unstable)

## CVE details

### CVE-2020-2307

Jenkins Kubernetes Plugin 1.27.3 and earlier allows low-privilege users to access possibly sensitive Jenkins controller environment variables.

### CVE-2020-2308

A missing permission check in Jenkins Kubernetes Plugin 1.27.3 and earlier allows attackers with Overall/Read permission to list global pod template names.

### CVE-2020-2309

A missing/An incorrect permission check in Jenkins Kubernetes Plugin 1.27.3 and earlier allows attackers with Overall/Read permission to enumerate credentials IDs of credentials stored in Jenkins.

-----
Scanned versions: nixos-unstable: bc9b956714e.

Cc @johanot
Cc @offlinehacker
Cc @saschagrunert

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138678
