From: "ptrcnull" <ptrcnull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium uses Widevine despite having BSD-3 license
Date: Sat, 06 Mar 2021 17:15:25 +0000
Message-ID: <115275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115275
X-GitHub-Login: ptrcnull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Nix installs a version of Chromium with Widevine on NixOS, despite not being enabled and goes through unfree license checks.

**To Reproduce**
Steps to reproduce the behavior:
1. Add `pkgs.chromium` to `environment.systemPackages`
2. Rebuild system configuration
3. Check `chrome://components` in Chromium

**Expected behavior**
- Widevine is not installed if not explicitly enabled.
or
- Chromium trips nonfree license checks and forces user to allow unfree packages.

**Screenshots**
![image](https://user-images.githubusercontent.com/26630168/110214961-75725f00-7ea7-11eb-9e25-f19b7f85b73a.png)
![image](https://user-images.githubusercontent.com/26630168/110214966-7d320380-7ea7-11eb-851b-411e0c5341d1.png)

**Notify maintainers**
@primeos
@thefloweringash
@bendlas


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.18, NixOS, 20.09.3368.16fc9eb7364 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(patrycja): `""`
 - channels(root): `"nixos-20.09.3368.16fc9eb7364, unstable-21.05pre272691.04ac9dcd311"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115275
