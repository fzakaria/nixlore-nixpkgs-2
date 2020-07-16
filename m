From: "aiverson" <aiverson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to launch several Zachtronics games.
Date: Thu, 16 Jul 2020 01:08:18 +0000
Message-ID: <93205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93205
X-GitHub-Login: aiverson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Ironclad Tactics, Opus Magnum, Shenzhen I/O fail to launch in steam linux runtime on nixos.

**To Reproduce**
Steps to reproduce the behavior:
1. Download one of the mentioned games
2. Press Play
3. Watch the game not start.

**Expected behavior**
The game should launch and create a window and be playable.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Inspecting the logs seems to indicate the lack of /etc/ld.so.cache and /sbin/ldconfig being problems.

**Notify maintainers**
@jagajaga 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.4, NixOS, 20.09pre231796.22a81aa5fc1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(aiverson): `"home-manager"`
 - channels(root): `"nixos-20.09pre231796.22a81aa5fc1, stable-19.03.173691.34c7eb7545d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - steam
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93205
