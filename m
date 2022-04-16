From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP testWaylandHeadless
Date: Sat, 16 Apr 2022 02:08:32 +0000
Message-ID: <168859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168859
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'll move these testing functions to a new file

currently works

```
$ nix build ".#foot.tests.headless"
foot> 00:00:00.000 [wlr] [render/wlr_renderer.c:322] drmGetDevices2 failed: No such file or directory
foot> 00:00:00.000 [wlr] [types/wlr_drm_lease_v1.c:705] No DRM backend supplied, failed tocreate wlr_drm_lease_v1_manager
foot> 00:00:00.000 [common/ipc-client.c:87] Unable to receive IPC response
*exit code 0*
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168859
base-commit: 4a28d0f3bdb9e883c70165cf2196b77a7eeaf952
