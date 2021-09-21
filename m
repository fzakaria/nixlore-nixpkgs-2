From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discourse NixOS test keeps restarting discourse
Date: Tue, 21 Sep 2021 20:50:55 +0000
Message-ID: <138844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138844
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Discourse NixOS test hangs

### Steps To Reproduce
Steps to reproduce the behavior:
```
nix-build nixos/tests/discourse.nix
```
log: https://gist.github.com/ryantm/2c60f2f041341afab0481fef56d30aa5

### Expected behavior
Test completes with success exit code.

### Notify maintainers

@talyz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[ryantm@home2:~/p/nixpkgs]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.3, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(ryantm): `"master"`
 - nixpkgs: `/nix/store/7ag892xlbbr0n07jxc2ipi7m93jqq34j-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138844
