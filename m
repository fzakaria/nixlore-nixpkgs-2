From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'indi-full' support for aarch64
Date: Tue, 08 Nov 2022 03:26:56 +0000
Message-ID: <200135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200135
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the `indi-full` package builds the `indi-3rdparty` drivers and firmwares  for `x86_64` . a support for `aarch64` is needed to have this package properly installed in Raspberry PI. 

references:
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix#L18
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix#L27
 
I believe it should be straight forward with adding a check for also `stdenv.isAarch64` though not too familiar with nixpkgs to contribute

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200135
