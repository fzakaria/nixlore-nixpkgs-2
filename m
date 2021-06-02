From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome extension "ddterm" does not work
Date: Wed, 02 Jun 2021 11:07:23 +0000
Message-ID: <125363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125363
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The "ddterm" extension does not work, because it lacks some NixOS-specific packaging magic having to do with `gjs`, typelibs etc (I don't understand anything about it, just keyword-googled #40474)

**To Reproduce**
Steps to reproduce the behavior:
1. add `gnomeExtensions.ddterm` to `environment.systemPackages`
2. login into Gnome
3. press F12
4. nothing visible happens.  "/run/current-system/sw/share/gnome-shell/extensions/ddterm@amezin.github.com/com.github.amezin.ddterm: line 5: exec: gjs: not found" appears in the user journal

**Notify maintainers**
@piegamesde  

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05.596.3a2e0c36e79 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(cmm): `"home-manager-21.05, nixpkgs-21.05.596.3a2e0c36e79, nixpkgs-unstable-21.11pre292293.84aa23742f6"`
 - channels(root): `"nixos-21.05.596.3a2e0c36e79, nixos-unstable-21.11pre292748.6933d068c5d"`
 - nixpkgs: `/home/cmm/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  gnomeExtensions
  gnome40Extensions
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125363
