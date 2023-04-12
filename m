From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pythonPackages.enaml
Date: Wed, 12 Apr 2023 14:35:20 +0000
Message-ID: <225896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225896
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A pythonPackages.enaml

### Build log
```
error: builder for '/nix/store/30zps21016jqbf9qjmy9wb5gwml8ydg4-python3.10-enaml-0.16.0.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./enaml-0.16.0-cp310-cp310-linux_x86_64.whl
       > Requirement already satisfied: kiwisolver>=1.2.0 in /nix/store/km6wpx1qkdz0mbblr0v52i89r3rhywva-python3.10-kiwisolver-1.4.4/lib/python3.10/site-packages (from enaml==0.16.0) (1.4.4)
       > Requirement already satisfied: bytecode>=0.13.0 in /nix/store/ja3jnd6nan1m6k1rmjb0fdsdlcz26gyl-python3.10-bytecode-0.14.0/lib/python3.10/site-packages (from enaml==0.16.0) (0.14.0)
       > ERROR: Could not find a version that satisfies the requirement pegen>=0.1.0 (from enaml) (from versions: none)
       > ERROR: No matching distribution found for pegen>=0.1.0
       > 
       For full logs, run 'nix log /nix/store/30zps21016jqbf9qjmy9wb5gwml8ydg4-python3.10-enaml-0.16.0.drv'.
```
### Additional context

Fails since 75dcf915a22b01b026fae9a2f /cc @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225896
