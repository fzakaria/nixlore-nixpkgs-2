From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Fri, 04 Feb 2022 05:11:35 +0000
Message-ID: <158079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Implementation part of https://github.com/NixOS/rfcs/pull/121

closes: #141803

###### Things needing to be done:

- [x] `services.xserver.videoDrivers` -> `hardware.gpu.drivers`
- [x] `hardware.opengl` -> `hardware.drivers`
- [x] Update nixos manual
- [x] Update other nixos modules
- [ ] Update hardcoded references to `/run/opengl-driver` (postponed til after 22.11)
- [x] Rename `addOpenGLRunpath` -> `addHardwareRunpath` https://github.com/NixOS/nixpkgs/pull/196174
- [ ] Add release notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158079
base-commit: d7a7447b85bf95827f6f59ae2a46594d7d7a8adb
