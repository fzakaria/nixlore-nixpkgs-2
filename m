From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electron,google-chrome: Ozone/Wayland is broken
Date: Fri, 04 Feb 2022 22:56:08 +0000
Message-ID: <158175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158175
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron: Broken since 16.0.6 (or 16.0.5): https://github.com/NixOS/nixpkgs/commit/e06082eda06ee586de17e0a060e8cd0eddd20c69
- Segfaults at startup (also tested via the not yet packaged version 17.0.0).
- **Actionable:** The packaging might need improvements for Ozone/Wayland support (s. Google Chrome changes - e.g. libglvnd, pciutils, and the changes for Vulkan).
- Relevant upstream issue for Electron 16: https://github.com/electron/electron/issues/32436

Google Chrome: Broken since M98(?).
- Software rendering still works (and hardware rendering might be fixable via flags or Nixpkgs packaging changes).
- TODO: Paste the logs (could be GPU driver dependent)

This issue lacks information but I decided to open it anyway to track those regressions. Any help would be welcome.

cc @Synthetica9 (https://github.com/NixOS/nixpkgs/issues/156352)
cc @travisbhartwell @manveru @prusnak (Electron maintainers)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158175
