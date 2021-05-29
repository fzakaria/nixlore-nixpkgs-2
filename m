From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] release.nix: add aarch64-darwin as a supportedSystem
Date: Sat, 29 May 2021 18:33:03 +0000
Message-ID: <124887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124887
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following makes hydra build packages for aarch64-darwin, but it doesn't block the channel if any of them fail.

We currently have 6 M1 mac minis that are idle.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124887
base-commit: 0d698e61863a9920fa92eb5fe6fa10cab4e415e0
