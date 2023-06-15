From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vbam
Date: Thu, 15 Jun 2023 20:07:51 +0000
Message-ID: <237969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237969
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `vbam`

### Build log

https://gist.github.com/NetaliDev/fefbb2e36a1c370a6278dbba62591f2e

### Additional context

It seems like it is broken since the `openal` update in #228487 (it builds on unstable when I revert the commit from this PR). I have also tested building with the new `openal` version and the recent master commit of `vbam` and the build succeeds there --> I have created an [issue](https://github.com/visualboyadvance-m/visualboyadvance-m/issues/1141) in the `vbam`-Repo where I ask for a version bump so that we can upgrade the package to a version that builds with `opanal` 1.23.1.

### Notify maintainers

@NetaliDev 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.29, NixOS, 23.11 (Tapir), 23.11pre494015.0eeebd64de8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237969
