From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: janet
Date: Wed, 09 Aug 2023 03:11:40 +0000
Message-ID: <248074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248074
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `janet` on an apple silicon darwin machine.

### Build log

[Gist with build log here](https://gist.github.com/vamega/fc419d50f12caa409d09a3bd58f926bf)

Obtained via `bzcat /nix/var/log/nix/drvs/h9/pmqy5s1lll5i9ww6a55mnd435zq6fj-janet-1.29.1.drv.bz2 | pbcopy`

### Additional context

I know this wasn't an issue a month ago, but haven't bisected this to be able to pinpoint when this started happening.

### Notify maintainers

@andrewchambers  @peterhoeg

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.1`
 - channels(varunmadiath): `"darwin, home-manager, nixpkgs"`
 - channels(root): `"darwin, nixpkgs-22.05pre383150.aab77df33af"`
 - nixpkgs: `/Users/madiath/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248074
