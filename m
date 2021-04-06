From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: High resolution scroll does not work for MX Master 3
Date: Tue, 06 Apr 2021 08:22:50 +0000
Message-ID: <118649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118649
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The high resolution scroll does not work for Logitech MX Master 3, even though it appears to be enabled in solaar cli.

This is the output of `solaar config 1`:

```
Wireless Mouse MX Master 3 (MX Master 3) [4082:857C1DE7]

# High Resolution Wheel Invert
# High-sensitivity wheel invert mode for vertical scroll.
#   possible values: on/true/t/yes/y/1 or off/false/f/no/n/0
hires-smooth-invert = False

# Wheel Resolution
# High-sensitivity mode for vertical scroll with the wheel.
#   possible values: on/true/t/yes/y/1 or off/false/f/no/n/0
hires-smooth-resolution = True

# Sensitivity (DPI)
#   possible values: one of [ 200, 250, 300, 350, 400, 450, 500, 550, 600, 650, 700, 750, 800, 850, 900, 950, 1000, 1050, 1100, 1150, 1200, 1250, 1300, 1350, 1400, 1450, 1500, 1550, 1600, 1650, 1700, 1750, 1800, 1850, 1900, 1950, 2000, 2050, 2100, 2150, 2200, 2250, 2300, 2350, 2400, 2450, 2500, 2550, 2600, 2650, 2700, 2750, 2800, 2850, 2900, 2950, 3000, 3050, 3100, 3150, 3200, 3250, 3300, 3350, 3400, 3450, 3500, 3550, 3600, 3650, 3700, 3750, 3800, 3850, 3900, 3950, 4000 ], or higher/lower/highest/max/lowest/min
dpi = NamedInt(2000, '2000')

# Smart Shift
# Automatically switch the mouse wheel between ratchet and freespin mode. The mouse wheel is always free at 0, and always locked at 50
smart-shift = 0
```

**Expected behavior**
High resolution scrolling is the essential feature of this mouse, it should work.

**Notify maintainers**
@peterhoeg 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.2, NixOS, 21.05.20210330.04a2b26 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"home-manager, nixos-21.05pre271444.9816b99e71c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118649
