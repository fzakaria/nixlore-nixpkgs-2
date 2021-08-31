From: "jupblb" <jupblb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luaformatter doesn't build on MacOS
Date: Tue, 31 Aug 2021 12:10:43 +0000
Message-ID: <136290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136290
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`luaformatter` doesn't build on MacOS

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p luaformatter` on MacOS

### Expected behavior
Enter nix shell with `luaformatter`

### Screenshots
N/A

### Additional context
Build log: https://pastebin.com/qRPQ3maZ
This is probably blocked by: https://github.com/NixOS/nixpkgs/issues/101229

### Notify maintainers

@figsoda @SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.14`
 - channels(jupblb): `"home-manager, nixpkgs-21.11pre312335.8d8a28b47b7"`
 - nixpkgs: `/Users/jupblb/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136290
