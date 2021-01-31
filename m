From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Desktop menu entries are missing from many desktop applications
Date: Sun, 31 Jan 2021 13:17:56 +0000
Message-ID: <111467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111467
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Many desktop applications don't come with .desktop files:

- [x] bristol #284846
- [x] polyphone #284827
- [x] ~avogadro~ https://github.com/NixOS/nixpkgs/pull/174634/commits/f1ca7eecbb1346bb67741850b359ea0778fcddab
- [x] armagetronad #284098
- [x] ioquake3 #250100
- [x] mupen64plus (`/nix/store/9dm04393k1jr2lyg0c9lmcj76byylsyn-mupen64plus-2.5.9/share/applications/mupen64plus.desktop`)
- [x] nethack-qt #284080
- [x] nexuiz #279467
- [x] openarena #250105
- [x] quake3e #279461
- [x] quakespasm #132826
- [x] sauerbraten: #145445
- [x] speed_dreams #287524
- [x] torcs #288021
- [x] trigger #288348
- [x] urbanterror #250216
- [x] yquake2 #286107
- [x] soundmodem (sudo soundmodemconfig) #302656
- [x] ~sleepyhead~ #202055
- [x] putty #287037
- [x] xcruiser #285579

**To Reproduce**
Steps to reproduce the behavior:
1. Install either of the given applications
2. Search in the menu for their shortcuts
3. Observe they are missing

**Expected behavior**
Desktop menus for these applications are missing.

**Screenshots**
Negative screenshots don't make sense

**Additional context**
Installed through configuration.nix, if that makes any difference.

**Notify maintainers**
Unsure who'd be the best person to speak to about this.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.93, NixOS, 20.09.2812.f18fbc33930 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2812.f18fbc33930, unstable-21.03pre265961.891f607d530"`
 - channels(dwd): `"home-manager-20.09, nixos-20.09.2812.f18fbc33930, unstable-21.03pre265961.891f607d530"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:

Unsure about that. At least packages above and possibly more.

Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111467
