From: "PoisonPhang" <PoisonPhang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia Drivers 530.41.03 Legacy Support
Date: Mon, 31 Jul 2023 18:49:25 +0000
Message-ID: <246396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246396
X-GitHub-Login: PoisonPhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After recent changes to `NixOS/nixpkgs/release-23.05/pkgs/os-specific/linux/nvidia-x11/default.nix`, it's impossible to intentionally select Nvidia drivers for version 530.41.03. 

All newer versions of the Nvidia (what's available in beta/latest/production) drivers currently result in screen flickering on my secondary display.

I believe this is caused by having two G-Sync enabled monitors, but that's a problem for Nvidia to fix. In the meantime, I would appreciate having 530.41.03 available via legacy driver selection.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246396
