From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: magnetophonDSP.MBDistortion build is broken
Date: Tue, 02 Mar 2021 15:19:36 +0000
Message-ID: <114854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114854
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The build of `magnetophonDSP.MBDistortion` currently fails on `master`:
```
                start L5 typeAnnotation

                end L5 typeAnnotation (duration : 0.00382304)

                start sharingAnalysis

                end sharingAnalysis (duration : 0.000597)

                start occurrences analysis

                end occurrences analysis (duration : 0.00136018)

        end prepare (duration : 0.0209589)
ERROR : path '/MBdistortion/frequency_bands/low/Drive' is already used
builder for '/nix/store/zqm71jig6i55d13b2rnivfds7q7am3xm-MBdistortion-1.1.1.drv' fail
ed with exit code 1
error: build of '/nix/store/zqm71jig6i55d13b2rnivfds7q7am3xm-MBdistortion-1.1.1.drv' 
failed
```
**Notify maintainers**

@magnetophon

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: magnetophonDSP.MBDistortion
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114854
