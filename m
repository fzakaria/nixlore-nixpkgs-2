From: "Algram" <Algram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openrazer daemon stopped working
Date: Sat, 11 Jul 2020 20:01:54 +0000
Message-ID: <92959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92959
X-GitHub-Login: Algram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The openrazer daemon service can not start on my system

**To Reproduce**
Steps to reproduce the behavior:
1. `hardware.openrazer.enable = true;`
2. install `razerGenie`
3. Error occurs (see screenshot below)

**Expected behavior**
The openrazer daemon works.

**Screenshots**
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/5053729/87232773-e10c3700-c3c1-11ea-8d1c-36f1525a0491.png)

**Additional context**
It is also pretty weird that I can not see the razer daemon status with the following command:
![image](https://user-images.githubusercontent.com/5053729/87232786-000ac900-c3c2-11ea-8b88-03827c60f644.png)


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.51, NixOS, 20.09pre234194.8d05772134f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre234194.8d05772134f, nixos-unstable-20.09pre234194.8d05772134f, nixpkgs-20.09pre234236.c87c474b17a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92959
