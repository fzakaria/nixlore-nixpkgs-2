From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: gogs-0.12.6: 1 advisory [8.8]
Date: Thu, 14 Apr 2022 18:07:59 +0000
Message-ID: <168664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168664
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=gogs&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gogs+in%3Apath&type=Code)

* [ ] [CVE-2019-10348](https://nvd.nist.gov/vuln/detail/CVE-2019-10348) CVSSv3=8.8 (nixos-unstable)

## CVE details

### CVE-2019-10348

Jenkins Gogs Plugin stored credentials unencrypted in job config.xml files on the Jenkins master where they can be viewed by users with Extended Read permission, or access to the master file system.

-----
Scanned versions: nixos-unstable: ff9efb0724d.

Cc @kalbasit
Cc @schneefux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168664
