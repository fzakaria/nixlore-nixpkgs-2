From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: jenkins-2.289.1: 2 advisories [7.5]
Date: Fri, 30 Jul 2021 19:34:02 +0000
Message-ID: <132132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132132
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=jenkins&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=jenkins+in%3Apath&type=Code)

* [ ] [CVE-2021-21671](https://nvd.nist.gov/vuln/detail/CVE-2021-21671) CVSSv3=7.5 (nixos-unstable)
* [ ] [CVE-2021-21670](https://nvd.nist.gov/vuln/detail/CVE-2021-21670) CVSSv3=4.3 (nixos-unstable)

## CVE details

### CVE-2021-21671

Jenkins 2.299 and earlier, LTS 2.289.1 and earlier does not invalidate the previous session on login.

### CVE-2021-21670

Jenkins 2.299 and earlier, LTS 2.289.1 and earlier allows users to cancel queue items and abort builds of jobs for which they have Item/Cancel permission even when they do not have Item/Read permission.

-----
Scanned versions: nixos-unstable: 1905f5f2e55.

Cc @coreyoconnor
Cc @earldouglas
Cc @fpletz
Cc @nequissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132132
