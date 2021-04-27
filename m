From: "umeat" <umeat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth headset audio becomes choppy after entering Teams meeting
Date: Tue, 27 Apr 2021 03:33:29 +0000
Message-ID: <120807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120807
X-GitHub-Login: umeat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Audio through my bluetooth headset sounds great, until I join a meeting in Microsoft Teams meeting. Once I join a meeting the audio becomes extremely choppy for ALL applications. The poor audio persists when I exit the Teams meeting, and doesn't return to normal until I kill the Teams application.

No idea if this is a Teams issue or something else.

**Metadata**
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.27, NixOS, 21.05pre282015.a73020b2a15 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre282015.a73020b2a15, nightingale-20.09.2016.19db3e5ea27"`
 - channels(brandon): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120807
