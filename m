From: "adasjusk" <adasjusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] oranglauncher: init at 10.1.0
Date: Sun, 13 Dec 2026 18:47:32 +0000
Message-ID: <601966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601966
X-GitHub-Login: adasjusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213184732.ibXixnCWv8mpv_vH1JGvCgSvVyJ6Bxi0vrNs3OBCN7k@z>

- The built-in updater is disabled in postPatch.
- Includes the commit maintainers: add adasjusk

OrangLauncher is Minecraft Java launcher with profile and modpack management, Fabric/Quilt/Forge/NeoForge/Optifine/Horizon support and Microsoft login. Minecraft Launcher legacy modernized.

Upstream: https://github.com/Orang-Studio/OrangLaunch. I'm the upstream author and will maintain it here.

# Things done there:
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601966
base-commit: 39b5f66b5e5b20ccd09f8bb68dfb44126068fe94
