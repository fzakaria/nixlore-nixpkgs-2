From: "selkie-diligent" <selkie-diligent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sourcehut.buildsrht fails to build
Date: Sat, 29 Oct 2022 15:12:56 +0000
Message-ID: <198478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198478
X-GitHub-Login: selkie-diligent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *nix build github:NixOS/nixpkgs/nixos-unstable#sourcehut.buildsrht*

### Build log
```
error: builder for '/nix/store/3ls5r4wnz7fcq7jxhndd425jw8w7s8r7-python3.10-buildsrht-0.82.8.drv' failed with exit code 1;
       last 10 log lines:
       > Installing collected packages: buildsrht
       > Successfully installed buildsrht-0.82.8
       > /build/source
       > Finished executing pipInstallPhase
       > pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > mv: cannot stat 'dist': No such file or directory
```

### Additional context
Other sourcehut python pkgs fail in a similar manner

### Notify maintainers
@eadwu @tjni 

### Metadata
`nix flake metadata github:NixOS/nixpkgs/nixos-unstable`

```
Resolved URL:  github:NixOS/nixpkgs/nixos-unstable
Locked URL:    github:NixOS/nixpkgs/448a599c49978c2794401bfc3a2e1fba1a8663be
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/hlqsxiwbmbgsp66xdlf5adlzz2y3xmh6-source
Revision:      448a599c49978c2794401bfc3a2e1fba1a8663be
Last modified: 2022-10-28 14:21:31
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198478
