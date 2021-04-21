From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-unstable channel not advancing
Date: Wed, 21 Apr 2021 23:00:16 +0000
Message-ID: <120120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120120
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-unstable` channel is wedged and cannot advance despite successful Hydra tested builds and completed , probably due to some bug in the channel scripts, but it's not clear.

One possibility is that a Nix update caused some of the NAR list files (like https://cache.nixos.org/zqwjsgl3g77h53n6blh0khkz77b9jaaw.ls) to be corrupted, but it's not clear why this is blocking the channel from advancing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120120
