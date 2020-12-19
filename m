From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnucash fails to launch AqBanking wizard
Date: Sat, 19 Dec 2020 18:48:53 +0000
Message-ID: <107213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107213
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The AqBanking Wizard fails to launch.

**To Reproduce**
Steps to reproduce the behavior:
1. Launch GNUCash
2. Tools -> Online Banking Setup -> Next -> Start AqBanking Wizard
3. Nothing happens

**Expected behavior**
GNUCash launches AqBanking wizard.

**Screenshots**
![image](https://user-images.githubusercontent.com/7216772/102696990-a345f100-4232-11eb-968f-4791a4e83b67.png)

**Additional context**
[gnucash.txt](https://github.com/NixOS/nixpkgs/files/5719988/gnucash.txt)

**Notify maintainers**
@peti @domenkozar 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 21.03pre257780.e9158eca70a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(dadada): `"home-manager, nixpkgs-unstable-21.03pre258014.2c0f6135aab"`
 - channels(tim.schubert): `"home-manager"`
 - channels(root): `"nixos-21.03pre257780.e9158eca70a, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gnucash
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107213
