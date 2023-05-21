From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gi-gtk-declarative
Date: Sun, 21 May 2023 05:45:38 +0000
Message-ID: <233158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233158
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `export NIXPKGS_ALLOW_BROKEN=1`
2. build the gi-gtk-declarative program
3.

### Build log

https://gist.github.com/ribosomerocker/2999f36d6776e2476f2c0174625aa596

### Additional context

The package is originally broken. The people I mention unbroke it a couple times, so maybe trying to unbreak will help?

### Notify maintainers

@divanorama @LuisChDev
I've seen some people mention the NixOS/Haskell team but I'm not sure if this is appropriate for this issue.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.11, NixOS, 23.05 (Stoat), 23.05.20230414.abe7316`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix Super) 2.14.0pre20230227_8eb4077`
 - nixpkgs: `/etc/nix/flake-channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233158
