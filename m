From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NSS issue prevent apps to connect anymore
Date: Mon, 27 Jul 2020 07:07:22 +0000
Message-ID: <93955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93955
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Recently I noticed that the Electron applications I commonly used ceased to be able to connect to the internet. Spotify, Discord, Slack cannot connect anymore.

**To Reproduce**
Steps to reproduce the behavior:
1. Use latest nixpkgs channel
2. Install Slack, Spotify or Discord
3. They cannot connect to their respective servers

**Expected behavior**
They should be able to connect to the internet.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.10, NixOS, 20.09pre236091.28fce082c8c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre236091.28fce082c8c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93955
