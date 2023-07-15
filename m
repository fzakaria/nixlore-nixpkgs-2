From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openresolv is missing sed in its wrapper
Date: Sat, 15 Jul 2023 00:40:15 +0000
Message-ID: <243564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243564
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

openresolv is missing sed in PATH
I just tried to run that command on unstable
```
nix build .#openresolv
➜ result/bin/resolvconf -R
/nix/store/r0iw20jzng26chwk29pzpmpyrqmdmq2g-openresolv-3.12.0/sbin/.resolvconf-wrapped: line 765: sed: command not found
```
### Expected behavior
according to the help, I was expecting the command:
`-R Show the system service restart command`

### Additional context
was trying to refresh some DNS entry in the cache

### Notify maintainers

### Metadata
nixos-unstable as of today

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243564
