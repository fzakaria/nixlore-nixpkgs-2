From: "zeta-00" <zeta-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to remove the default themes and plugins from services.wordpress as well as update wordpress?
Date: Mon, 21 Feb 2022 05:54:35 +0000
Message-ID: <161168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161168
X-GitHub-Login: zeta-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Greetings,

I'm using the nixos services.wordpress module to host my website and it's going great, but, the issue that I'm having has to do with the built-in themes, plugins as well as wordpress itself.

Whenever I update wordpress and it's plugins, there's still red update icons that show up and message that wordpress and the built-in themes and plugins are out of date?

### Steps to reproduce
Attempted to manually delete the built-in themes and plugins, and updated wordpress with nix, but, the red out of date notification still persists?


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

> nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.3.0, macOS 12.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(apple): `""`
 - channels(root): `"darwin, home-manager, nixpkgs-unstable-21.11pre311289.503209808cd, nixpkgs-21.11pre309670.253aecf69ed"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161168
