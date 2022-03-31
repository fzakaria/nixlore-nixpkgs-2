From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: gogs-0.12.5: 2 advisories [8.8]
Date: Thu, 31 Mar 2022 19:55:41 +0000
Message-ID: <166648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166648
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=gogs&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gogs+in%3Apath&type=Code)

* [ ] [CVE-2019-10348](https://nvd.nist.gov/vuln/detail/CVE-2019-10348) CVSSv3=8.8 (nixos-unstable)
* [ ] [CVE-2022-0415](https://nvd.nist.gov/vuln/detail/CVE-2022-0415) CVSSv3=8.8 (nixos-unstable)

## CVE details

### CVE-2019-10348

Jenkins Gogs Plugin stored credentials unencrypted in job config.xml files on the Jenkins master where they can be viewed by users with Extended Read permission, or access to the master file system.

### CVE-2022-0415

Remote Command Execution in uploading repository file in GitHub repository gogs/gogs prior to 0.12.6.

-----
Scanned versions: nixos-unstable: 710fed5a248.

Cc @kalbasit
Cc @schneefux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166648
