From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mosquitto module sets deprecated options after 2.0 upgrade
Date: Tue, 27 Apr 2021 12:27:02 +0000
Message-ID: <120860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120860
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
The 'bind_address' option is now deprecated and will be removed in a future version. The behaviour will default to true.
The 'port' option is now deprecated and will be removed in a future version. Please use 'listener' instead.
```
**Expected behavior**
The nixos module should be aware of the deprecated options and the resulting config should be updated.

**Notify maintainers**

@peterhoeg

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```yml
 - system: `"aarch64-linux"`
 - host os: `Linux 5.11.14, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre269213.3d5946bfbec"`
 - nixpkgs: `/nix/store/gf0a1i6r2sfs2m7n477gpmcg2f27i223-ffc8qlwqwyrmam7nswdra8zylflm63sr-nixos-unstable-src`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mosquitto
# a list of nixos modules affected by the problem
module: mosquitto
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120860
