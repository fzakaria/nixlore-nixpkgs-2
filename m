From: "daizeng1984" <daizeng1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tickrs fails build on darwin
Date: Sun, 07 Feb 2021 22:25:51 +0000
Message-ID: <112338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112338
X-GitHub-Login: daizeng1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cannot build tickrs on darwin:
```
  cargo:warning=curl/lib/vtls/sectransp.c:45:10: fatal error: 'Security/Security.h' file not found
  cargo:warning=#include <Security/Security.h>
  cargo:warning=         ^~~~~~~~~~~~~~~~~~~~~
  cargo:warning=1 error generated.
  exit code: 1

  --- stderr
  fatal: not a git repository (or any of the parent directories): .git
```
**To Reproduce**
Steps to reproduce the behavior:
1. clone nixpkgs
2. nix-build . -A tickrs

**Expected behavior**
Success

**Screenshots**
N/A
**Additional context**

**Notify maintainers**

@mredaelli

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(zdai): `"home-manager, nixpkgs-21.03pre265283.fd0daed2e8d"`
 - nixpkgs: `/Users/zdai/.nix-defexpr/channels/nixpkgs`
 -
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
tickrs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112338
