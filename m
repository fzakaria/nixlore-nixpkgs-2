From: "Pheoxy" <Pheoxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox 6.1.x error 9 on nixos-install
Date: Thu, 27 Aug 2020 09:40:37 +0000
Message-ID: <96452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96452
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Virtualbox version 6.1.x will error on install.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Virtualbox 6.1.x
2. Create a NixOS vm and configure normally.
3. Run `nixos-install`

**Expected behavior**
The install will error on `nixos-system-nixos` dependencies `error 9 while decompressing xz file`.

**Metadata**
`nix-shell -p nix-info --run "nix-info -m"`
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/d43v6bx7r6fcaq3fbbfd5mwh1f5s7rmg-bash-interactive-4.4-p23-dev
copying path '/nix/store/d43v6bx7r6fcaq3fbbfd5mwh1f5s7rmg-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.61, NixOS, 20.03.2849.feff2fa6659 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2849.feff2fa6659"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96452
