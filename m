From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: bluez-5.62: 1 advisory [8.8]
Date: Thu, 31 Mar 2022 19:44:09 +0000
Message-ID: <166619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166619
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=bluez&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bluez+in%3Apath&type=Code)

* [ ] [CVE-2022-0204](https://nvd.nist.gov/vuln/detail/CVE-2022-0204) CVSSv3=8.8 (nixos-21.11)

## CVE details

### CVE-2022-0204

A heap overflow vulnerability was found in bluez in versions prior to 5.63. An attacker with local network access could pass specially crafted files causing an application to halt or crash, leading to a denial of service.

-----
Scanned versions: nixos-21.11: efea022d6fe.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166619
