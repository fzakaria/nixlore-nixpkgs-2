From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: buildah-1.23.1: 1 advisory [6.8]
Date: Thu, 14 Apr 2022 18:07:39 +0000
Message-ID: <168655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168655
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=buildah&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=buildah+in%3Apath&type=Code)

* [ ] [CVE-2022-27651](https://nvd.nist.gov/vuln/detail/CVE-2022-27651) CVSSv3=6.8 (nixos-21.11)

## CVE details

### CVE-2022-27651

A flaw was found in buildah where containers were incorrectly started with non-empty default permissions. A bug was found in Moby (Docker Engine) where containers were incorrectly started with non-empty inheritable Linux process capabilities, enabling an attacker with access to programs with inheritable file capabilities to elevate those capabilities to the permitted set when execve(2) runs. This has the potential to impact confidentiality and integrity.

-----
Scanned versions: nixos-21.11: a62ce97f92b.

Cc @Profpatsch
Cc @adisbladis
Cc @kalbasit
Cc @saschagrunert
Cc @vdemeester
Cc @zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168655
