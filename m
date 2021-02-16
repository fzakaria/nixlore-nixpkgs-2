From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error: ipfs repo needs migration
Date: Tue, 16 Feb 2021 22:23:07 +0000
Message-ID: <113343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113343
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After updating the channel, IPFS does not start anymore.

```
Feb 16 22:35:29 nas systemd[1]: Starting IPFS Initializer...
Feb 16 22:35:29 nas ipfs-init-start[1076]: Error: ipfs repo needs migration
Feb 16 22:35:29 nas systemd[1]: ipfs-init.service: Main process exited, code=exited, status=1/FAILURE
Feb 16 22:35:29 nas systemd[1]: ipfs-init.service: Failed with result 'exit-code'.
Feb 16 22:35:29 nas systemd[1]: Failed to start IPFS Initializer.
```

It would be nice if a migration would be done automatically if needed.

Or at least document the process in the release notes.

**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
IPFS just working

**Notify maintainers**
@fpletz

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.97, NixOS, 20.09.3124.2118cf551b9 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3124.2118cf551b9, nixos-unstable-21.05pre269929.ff96a0fa563"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: ipfs
# a list of nixos modules affected by the problem
module: ipfs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113343
