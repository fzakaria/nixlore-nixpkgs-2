From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: releaseTools.debBuild doesn't seem to work anymore and should/maybe be removed.
Date: Wed, 18 Aug 2021 00:11:15 +0000
Message-ID: <134572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134572
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

releaseTools.debBuild

pkgs/build-support/release/debian-build.nix

https://nixos.wiki/wiki/Nixpkgs/Building_RPM_DEB_with_nixpkgs

### Steps To Reproduce
Steps to reproduce the behavior:
1. .. follow wiki instruction
2.  nix-build ./deb.nix

### Expected behavior
A clear and concise description of what you expected to happen.

builds a .deb package

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

even if this did work seems the 'checkinstall' utility it uses is out of date and marked insecure.

This can probably be removed or upgraded to use the newer 'fpm' tool instead.

Probably quite useful so nix can output things for other systems :-)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(xxx): `"nixgl"`
 - channels(root): `"nixos-21.11pre307920.6df7b8f3985"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134572
