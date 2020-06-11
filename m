From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: "Copy Kitty" crashes when displaying Story Mode thumbnails
Date: Thu, 11 Jun 2020 08:28:29 +0000
Message-ID: <90129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90129
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Displaying level thumbnails causes the game to freeze. Music still plays. This issue doesn't happen on Ubuntu.

**To Reproduce**
Steps to reproduce the behavior:
1. Launch Copy Kitty with Proton 5.0-8 (I don't know if demo will work for that, because it doesn't download for me)
2. Select "Start Windowed"
3. Select "Story Mode"
4. Select "Boki"
5. Select "World 1: Power On"

**Expected behavior**
The game shouldn't freeze.

**Screenshots**
The game is frozen here.

![image](https://user-images.githubusercontent.com/1297598/84361878-9f268000-abcc-11ea-85e0-452ac096e946.png)

**Additional context**
Removing `SDL2_image-x86.dll` avoids the freeze, and causes loading thumbnails to fail, albeit doing so will cause the game to crash after selecting the stage.

My hardware:
GPU: NVIDIA GeForce GTX 750 Ti
CPU: Intel Core i7-2600 @ 3.40GHz

**Notify maintainers**

@jagajaga

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.44, NixOS, 20.03.2107.70717a337f7 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2107.70717a337f7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: steam
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90129
