From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.splinter: No matching distribution found for six
Date: Sat, 10 Apr 2021 07:22:13 +0000
Message-ID: <118974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118974
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I cannot install anything that depends on splinter (such as searx), as it doesn't seem cached and fails to build

**To Reproduce**
Steps to reproduce the behavior:

```
$ nix-shell -p python3Packages.splinter
...
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/splinter-0.14.0/dist /build/splinter-0.14.0
Processing ./splinter-0.14.0-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement six (from splinter)
ERROR: No matching distribution found for six
error: builder for '/nix/store/wy7zmvqm0ajkvxn70yyxv696sizbvnkw-python3.8-splinter-0.14.0.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'splinter-0.14.0.dist-info/top_level.txt'
       > adding 'splinter-0.14.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/splinter-0.14.0/dist /build/splinter-0.14.0
       > Processing ./splinter-0.14.0-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement six (from splinter)
       > ERROR: No matching distribution found for six
       For full logs, run 'nix log /nix/store/wy7zmvqm0ajkvxn70yyxv696sizbvnkw-python3.8-splinter-0.14.0.drv'.
```

**Additional context**

this was on nixos-unstable (9e377a6ce42dccd9b624ae4ce8f978dc892ba0e2)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118974
