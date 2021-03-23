From: "mixmixmix" <mixmixmix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam version 1.0.0.68 not available from steam servers (package broken)
Date: Tue, 23 Mar 2021 12:20:03 +0000
Message-ID: <117347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117347
X-GitHub-Login: mixmixmix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In current master We are building version 1.0.0.68
https://github.com/NixOS/nixpkgs/blob/f5e8bdd07d1afaabf6b37afc5497b1e498b8046f/pkgs/games/steam/steam.nix#L5
using a fetch link:
https://github.com/NixOS/nixpkgs/blob/f5e8bdd07d1afaabf6b37afc5497b1e498b8046f/pkgs/games/steam/steam.nix#L12
However only 61 and 69 are available currently on that server

```
checking for ranlib... ranlib
checking how to run the C preprocessor... gcc -E
checking for grep that handles long lines and -e... /nix/store/rxkghln0km9axapv94iz3pcsln6ricms-gnugrep-3.4/bin/grep
checking for egrep... /nix/store/rxkghln0km9axapv94iz3pcsln6ricms-gnugrep-3.4/bin/grep -E
checking for ANSI C header files... yes
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 
error: cannot download steam_1.0.0.68.tar.gz from any mirror
builder for '/nix/store/mdqdm46dn5srkbpq7nj5b3myw5ibsmx7-steam_1.0.0.68.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/1dfpdgnjx23iar1misrcpnn0f8y05ja0-steam-original-1.0.0.68.drv': 1 dependencies couldn't be built
building '/nix/store/4y9jdgyccpq35v66zmkh4m9mn7icp11f-system-generators.drv'...
cannot build derivation '/nix/store/484razp2idrn3gb3kdg6lki1jlh4wpph-steam.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/996p5iw6w1zayq1zpavcq5ndfxnsr4mv-system-path.drv': 1 dependencies couldn't be built
building '/nix/store/m0gk66q6pmf4d4b0nd72najf8jp7wn4k-system-shutdown.drv'...
building '/nix/store/gx2nm1z7r5a3yfm7aagzv6hrply3gnf4-udev-rules.drv'...
building '/nix/store/km9fp79wbvmfcbrg0bvc5669cjy7y42a-unit-NetworkManager-dispatcher.service.drv'...
building '/nix/store/rxlb77v3xjrpxc3vhha459fsm1zyi71g-unit-NetworkManager-wait-online.service.drv'...
building '/nix/store/vgh3ryvx97j4qwx0qy2fwhqh0vhkhmvs-unit-NetworkManager.service.drv'...
building '/nix/store/af0h4aymr19ysrby9q7rcnynyjjdlcvi-unit-acpid.service.drv'...
cannot build derivation '/nix/store/mgsyp4s55qrxa21r02spvkkldnhj0h26-nixos-system-badger-20.09.3549.6109ba4f307.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mgsyp4s55qrxa21r02spvkkldnhj0h26-nixos-system-badger-20.09.3549.6109ba4f307.drv' failed
```

I believe @jonringer you did last update of the version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117347
