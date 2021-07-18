From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME apps freezing and crashing
Date: Sun, 18 Jul 2021 18:41:03 +0000
Message-ID: <130574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130574
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Every time I open a GNOME application such as `nautilus` or `gnome.pomodoro` it freezes and then crashes after a few seconds.

**To Reproduce**
Steps to reproduce the behavior:
1. Open `nautilus`/`gnome-pomodoro`
2. See it freezing
3. See it crashing a few seconds later

**Expected behavior**
The app should not freeze and crash.

**Screenshots**
![image](https://user-images.githubusercontent.com/25647735/126078548-b446e5d0-f17f-4fb2-ba3f-e321f3355bff.png)


**Additional context**
Opening them with `sudo` works as expected.

**Metadata**
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.12.15, NixOS, 21.05.20210717.b2f87e0 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.11pre295280.fa0326ce523"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130574
