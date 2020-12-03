From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE System Color Corrections doesn't load libraries
Date: Thu, 03 Dec 2020 17:01:13 +0000
Message-ID: <105806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105806
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Opening the Color Corrections tab in system settings won't work.

**To Reproduce**
1. enable `plasma5` with the necessary libraries, which seem to be
  - `argyllcms`
  - `colord-kde`
  - `displaycal`
(not exactly sure, but this used to work. not sure when this behavior changed)
2. Open System Settings and navigate to Color Corrections

**Expected behavior**
systemsettings5 should load the correct libraries 

**Additional context**
Error Message:
The shared library was not found.


Possible Reasons:
  - An error occured during your last system upgrade, leaving an orphaned control module behind
  - You have old third party modules lying around.

Check these points carefully and try to remove the module mentioned in the error message. If this fails, consider contacting your distributor or packager.

**Screenshots**:
![systemsettings5](https://user-images.githubusercontent.com/5024958/101061895-4b03c380-3591-11eb-9fc7-0ba23a4d5844.png)


**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.80, NixOS, 20.09.2076.ffb3aab257e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2076.ffb3aab257e"`
 - channels(motoko): `"home-manager-20.09, nixpkgs-unstable-21.03pre254279.6f0c00907bb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105806
