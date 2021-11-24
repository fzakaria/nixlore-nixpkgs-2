From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant: wpa_dbus_property_changed errors
Date: Wed, 24 Nov 2021 05:00:53 +0000
Message-ID: <147219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147219
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
wpa_supplicant produces the following errors:

```
dbus: wpa_dbus_property_changed: no property RoamTime in object /fi/w1/wpa_supplicant1/Interfaces/0
dbus: wpa_dbus_property_changed: no property RoamComplete in object /fi/w1/wpa_supplicant1/Interfaces/0
```

### Steps To Reproduce
Steps to reproduce the behavior:
IDK how to reliably reproduce this behavior cause it's definitely dependent on the wireless environment.

### Expected behavior
There should be no errors logged

### Screenshots
If applicable, add screenshots to help explain your problem.

### Notify maintainers
cc @globin @rnhmjoj

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.20, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - nixpkgs: `/nix/store/ixpnxqyishs7xp7sz2dpjx960pszpfwc-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: networking.wpa_supplicant
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147219
