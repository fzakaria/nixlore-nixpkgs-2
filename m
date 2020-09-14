From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thunderbird 78.2.2 rendering issues
Date: Mon, 14 Sep 2020 19:51:22 +0000
Message-ID: <97994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97994
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Thunderbird 78.2.1 f56bda0c0c6ccdd405398a0ab3a5cbc75aaad405 is working.
master cc4a33d78c0fdfc8d64274179c24d8188153287a (Thunderbird 78.2.2) has rendering issues (see screenshot). Most buttons do not react to clicks and the menu is also not reacting.

**To Reproduce**
Switch to the mentioned commit and rebuild.

**Expected behavior**
Normally working thunderbird.

**Screenshots**
![image](https://user-images.githubusercontent.com/13287984/93130992-ab424200-f6d3-11ea-9230-3bfcdfa38544.png)

**Notify maintainers**
@edolstra 
@lovesegfault
@nbp

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.8, NixOS, 21.03.20200914.cc4a33d (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`
 - channels(root): `"nixos-20.09pre242714.a31736120c5, home-manager"`
 - channels(moritz): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97994
