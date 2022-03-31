From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: gradle-5.6.4: 1 advisory [8.1]
Date: Thu, 31 Mar 2022 19:55:43 +0000
Message-ID: <166649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166649
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=gradle&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gradle+in%3Apath&type=Code)

* [ ] [CVE-2022-25364](https://nvd.nist.gov/vuln/detail/CVE-2022-25364) CVSSv3=8.1 (nixos-unstable)

## CVE details

### CVE-2022-25364

In Gradle Enterprise before 2021.4.2, the default built-in build cache configuration allowed anonymous write access. If this was not manually changed, a malicious actor with network access to the build cache could potentially populate it with manipulated entries that execute malicious code as part of a build. As of 2021.4.2, the built-in build cache is inaccessible-by-default, requiring explicit configuration of its access-control settings before it can be used. (Remote build cache nodes are unaffected as they are inaccessible-by-default.)

-----
Scanned versions: nixos-unstable: 710fed5a248.

Cc @liff
Cc @lorenzleutgeb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166649
