From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tests failing for paperless-ng
Date: Fri, 03 Sep 2021 20:27:52 +0000
Message-ID: <136626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136626
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to set up paperless-ng for the first time leads to tests, and ultimately the build, failing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `services.paperless-ng.enable = true`
2. run `nixos-rebuild switch`

### Expected behavior
Paperless-ng is built and started

### Log File
[paperless-ng.log](https://github.com/NixOS/nixpkgs/files/7108334/paperless-ng.log)

### Notify maintainers

@earvstedt

@Flakebi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.61, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(johannes): `""`
 - channels(root): `"nixos-21.11pre312722.9df8a8489e3, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: paperless-ng
# a list of nixos modules affected by the problem
module: services.paperless-ng
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136626
