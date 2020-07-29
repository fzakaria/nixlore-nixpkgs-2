From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some Electron apps cannot access the network
Date: Wed, 29 Jul 2020 02:38:05 +0000
Message-ID: <94122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94122
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Some Electron apps that I attempt to run are unable to access the network. This includes Discord, Google Play Music Desktop Player.

If started in the terminal, Discord repeatedly shows the following error:
```
[WebContents] did-fail-load -2 ERR_FAILED retry in 1000 ms
[WebContents] retrying load https://ptb.discordapp.com/app?_=1595990016446
```
GPMDP shows no errors, but refuses to load.

Element Desktop still works.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Discord
2. Attempt to start Discord
3. Observe the infinite spinner as it attempts to make HTTP requests

**Expected behavior**

The app is able to access the internet and launches properly.

**Screenshots**

![Screenshot from 2020-07-28 19-36-16](https://user-images.githubusercontent.com/9790772/88750109-aa485780-d109-11ea-8dbd-c3dd83343447.png)
![Screenshot from 2020-07-28 19-36-53](https://user-images.githubusercontent.com/9790772/88750123-b3392900-d109-11ea-9666-f9adc9c9edf5.png)

**Additional context**

This happened soon after a routine rebuild.

**Notify maintainers**

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.10, NixOS, 20.09pre236138.970b2b853d4 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre236138.970b2b853d4, home-manager"`
 - channels(anna): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94122
