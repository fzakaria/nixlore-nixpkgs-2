From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages.reperf: add printbox-text to propagatedBuildInputs
Date: Fri, 13 May 2022 13:10:38 +0000
Message-ID: <172864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172864
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.reperf: add printbox-text to propagatedBuildInputs

Fixing propagatedBuildInputs (as advised at https://github.com/NixOS/nixpkgs/pull/172716#issuecomment-1125723550)
```
$ cat result/lib/ocaml/4.13.1/site-lib/reperf/META 
package "lib" (
  directory = "lib"
  version = "dev"
  description = ""
  requires = "printbox-text unix"
  archive(byte) = "reperf.cma"
  archive(native) = "reperf.cmxa"
  plugin(byte) = "reperf.cma"
  plugin(native) = "reperf.cmxs"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172864
base-commit: 9b0eb325caeeffc5f5ac7c456b4c847f5c019ad0
