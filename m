From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: devpi-client (via devpi-common)
Date: Thu, 11 May 2023 20:14:58 +0000
Message-ID: <231346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231346
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Build log
```
error: builder for '/nix/store/y3b827as5z27dz76vjkzv3l1nwiw1x9w-python3.10-devpi-common-3.7.2.drv' failed with exit code 1;
       last 10 log lines:
       > installing
       > Executing pipInstallPhase
       > /build/devpi-common-3.7.2/dist /build/devpi-common-3.7.2
       > Processing ./devpi_common-3.7.2-py2.py3-none-any.whl
       > Requirement already satisfied: py>=1.4.20 in /nix/store/5h6wgiyq8j24m7cxxkh68hb0ksifnfhi-python3.10-py-1.11.0/lib/python3.10/site-packages (from devpi-common==3.7.2) (1.11.0)
       > Requirement already satisfied: lazy in /nix/store/cp9c8d64xbqksclgm980796zi0p9p8jb-python3.10-lazy-1.4/lib/python3.10/site-packages (from devpi-common==3.7.2) (1.4)
       > Requirement already satisfied: requests>=2.3.0 in /nix/store/yb0w3zz1dvhhv071jm5jsnq3x912v0x9-python3.10-requests-2.28.2/lib/python3.10/site-packages (from devpi-common==3.7.2) (2.28.2)
       > ERROR: Could not find a version that satisfies the requirement packaging<22 (from devpi-common) (from versions: none)
       > ERROR: No matching distribution found for packaging<22
       > 
       For full logs, run 'nix log /nix/store/y3b827as5z27dz76vjkzv3l1nwiw1x9w-python3.10-devpi-common-3.7.2.drv'.
error: 1 dependencies of derivation '/nix/store/821vdydlnbsv5m17895gb1wzag3b2ik0-devpi-client-6.0.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4jdh8hlvaywfnzcp728myqg8d9az1d8i-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r4xd3v1xbkss3741wh3mn0180q8csy0y-nixos-system-conix-23.05.20230506.897876e.drv' failed to build
```
### Additional context

Using nixos-unstable 897876e4c484f1e8f92009fd11b7d988a121a4e7

### Notify maintainers

@makefu @nlewo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231346
