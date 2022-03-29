From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/resolvconf: allow different implementations
Date: Tue, 29 Mar 2022 20:06:26 +0000
Message-ID: <166308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166308
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/139526 and possibly https://github.com/NixOS/nixpkgs/pull/118742#issuecomment-816929646 by adding a `networking.resolvconf.package` option that can be either openresolv or systemd depending on the chosen implementation.

Weakly depends on
- https://github.com/NixOS/nixpkgs/pull/163958 and
- https://github.com/NixOS/nixpkgs/pull/166142

for the other wg-quick improvements.

Note: networkd users should probably be encouraged to define their wireguard config in networkd directly, but there's no reason the wg-quick module shouldn't also work for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166308
base-commit: ae130530ce28de0a1c5fba00a9b636772bb771f6
