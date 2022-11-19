From: "panda2134" <ljypanda@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] netlify-cli: 6.13.2 -> 12.2.4
Date: Sat, 19 Nov 2022 17:02:54 +0000
Message-ID: <201937.patch.ae83b9c7c656@nixpkgs.nixlore.dev>
In-Reply-To: <201937@nixpkgs.nixlore.dev>
References: <201937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201937/commits/ae83b9c7c656f4556ff2af3115d13aa90742d527
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates netlify-cli to 12.2.4, while switching to NodeJS 16.
According to its issue page, there seems to be problems running
this tool with NodeJS 18, so we'd better stick to NodeJS 16
instead.
---
 .../web/netlify-cli/composition.nix           |    6 +-
 pkgs/development/web/netlify-cli/default.nix  |    8 +-
 pkgs/development/web/netlify-cli/generate.sh  |    4 +-
 .../web/netlify-cli/netlify-cli.json          |    8 +-
 pkgs/development/web/netlify-cli/node-env.nix |  215 +-
 .../web/netlify-cli/node-packages.nix         | 7105 ++++++++---------
 6 files changed, 3540 insertions(+), 3806 deletions(-)

[nixlore: this patch is 488731 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/web/netlify-cli/composition.nix b/pkgs/development/web/netlify-cli/composition.nix
diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
diff --git a/pkgs/development/web/netlify-cli/generate.sh b/pkgs/development/web/netlify-cli/generate.sh
diff --git a/pkgs/development/web/netlify-cli/netlify-cli.json b/pkgs/development/web/netlify-cli/netlify-cli.json
diff --git a/pkgs/development/web/netlify-cli/node-env.nix b/pkgs/development/web/netlify-cli/node-env.nix
diff --git a/pkgs/development/web/netlify-cli/node-packages.nix b/pkgs/development/web/netlify-cli/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ae83b9c7c656f4556ff2af3115d13aa90742d527.patch
