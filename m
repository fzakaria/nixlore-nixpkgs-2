From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: crun-1.3: 1 advisory [7.5]
Date: Thu, 14 Apr 2022 18:07:49 +0000
Message-ID: <168659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168659
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=crun&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=crun+in%3Apath&type=Code)

* [ ] [CVE-2022-27650](https://nvd.nist.gov/vuln/detail/CVE-2022-27650) CVSSv3=7.5 (nixos-21.11)

## CVE details

### CVE-2022-27650

A flaw was found in crun where containers were incorrectly started with non-empty default permissions. A vulnerability was found in Moby (Docker Engine) where containers were started incorrectly with non-empty inheritable Linux process capabilities. This flaw allows an attacker with access to programs with inheritable file capabilities to elevate those capabilities to the permitted set when execve(2) runs.

-----
Scanned versions: nixos-21.11: a62ce97f92b.

Cc @adisbladis
Cc @saschagrunert
Cc @vdemeester
Cc @zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168659
