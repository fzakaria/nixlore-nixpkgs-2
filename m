From: "kylegentle" <kylegentle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-devedition-bin app icons collide with firefox
Date: Fri, 24 Jul 2020 01:14:28 +0000
Message-ID: <93734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93734
X-GitHub-Login: kylegentle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
firefox-devedition-bin cannot be installed alongside firefox due to a collision between app icons.

### Steps to reproduce

1. Install `firefox`
2. Attempt to install `firefox-devedition-bin`

The resulting output includes the error message: ```collision between `/nix/store/jxav4v47kag8jxsrysj86crkag3c529i-firefox-devedition-bin-76.0b1/share/icons/hicolor/16x16/apps/firefox.png' and `/nix/store/1hjmd6sb4hb5al15lgbnmkjm83d7q9f2-firefox-77.0.1/share/icons/hicolor/16x16/apps/firefox.png'```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.48, NixOS, 20.03.2351.f8248ab6d9e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93734
