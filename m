From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox start crashes in sway while checking if it's default browser or not.
Date: Mon, 15 Jun 2020 04:25:13 +0000
Message-ID: <90436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90436
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Starting Firefox with "Always check if Firefox is your default browser" checked in preferences crashes it possibly only in sway as I haven't tried with other environments.

**To Reproduce**
Steps to reproduce the behavior:
1. Check "Always check if Firefox is your default browser"
2. Start Firefox
3. Start again, it gives option to start it in safe mode.

**Additional context**
Problem occures in swaywm.
I tried both firefox-wayland and unstable.firefox-wayland, no luck.
I might need to open a new issue for it, but making firefox default browser setting doesn't do anything in sway.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
`these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/wqfv04xz2rpl2326ijghn1f2qgiyplb4-bash-interactive-4.4-p23-dev
copying path '/nix/store/wqfv04xz2rpl2326ijghn1f2qgiyplb4-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.18, NixOS, 20.03.2157.db31e48c5c8 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2157.db31e48c5c8, nixos-unstable-20.09pre228622.029a5de0839"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos``

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90436
