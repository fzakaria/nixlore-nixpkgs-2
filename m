From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvfetcher
Date: Fri, 18 Aug 2023 13:20:44 +0000
Message-ID: <249962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249962
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `NIXPKGS_ALLOW_BROKEN=1 nix-build -A nvfetcher`

### Build log

Relevant bits:
```
       > Error: Setup: Encountered missing or private dependencies:
       > aeson >=1.5.6 && <2.1
```
### Additional context

Marked broken in 72573db36b51713115046b1831873b9da583017c.

### Notify maintainers

@berberman

### Metadata

https://hydra.nixos.org/build/231635785

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249962
