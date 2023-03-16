From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnuradio: fix on darwin-aarch64
Date: Thu, 16 Mar 2023 06:24:18 +0000
Message-ID: <221433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221433
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- A hash mistake prevented volk 2.5.0 from being built on darwin-aarch64 (the patch phase fails).
- gnuradio's moveUdevRules should only be run on Linux targets.
- Adding ncurses to gnuradio's buildInputs when examples are enabled allows the toy ASCII art DFT viewer to be built.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221433
base-commit: 3fe36f47bdaf277d3ffe8ee99407a4e2d22ba142
