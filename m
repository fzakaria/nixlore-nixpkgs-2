From: "Split7fire" <Split7fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNSS_SDR: add -DENABLE_OSMOSDR=ON to build flags
Date: Mon, 14 Feb 2022 15:30:26 +0000
Message-ID: <159996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159996
X-GitHub-Login: Split7fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working with gnss-sdr found out that `gnss-sdr` package in nixos built without osmosdr support. Looking through [nixos packages](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/applications/radio/gnss-sdr/default.nix#L85) confirm this.
Can we just add add `-DENABLE_OSMOSDR=ON` to cmakeFlags?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159996
