From: "panda2134" <ljypanda@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] netlify-cli: 6.13.2 -> 12.2.4
Date: Thu, 24 Nov 2022 13:58:45 +0000
Message-ID: <202678.patch.4e8a468884c2@nixpkgs.nixlore.dev>
In-Reply-To: <202678@nixpkgs.nixlore.dev>
References: <202678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202678/commits/4e8a468884c25e75505085ebf38843fd323ab604
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates netlify-cli to 12.2.4, while switching to NodeJS 16.
According to its issue page, there seems to be problems running
this tool with NodeJS 18, so we'd better stick to NodeJS 16
instead.

(cherry picked from commit ae83b9c7c656f4556ff2af3115d13aa90742d527)
---
 .../web/netlify-cli/composition.nix           |    6 +-
 pkgs/development/web/netlify-cli/default.nix  |    8 +-
 pkgs/development/web/netlify-cli/generate.sh  |    4 +-
 .../web/netlify-cli/netlify-cli.json          |    8 +-
 pkgs/development/web/netlify-cli/node-env.nix |  215 +-
 .../web/netlify-cli/node-packages.nix         | 7105 ++++++++---------
 6 files changed, 3540 insertions(+), 3806 deletions(-)

[nixlore: this patch is 488801 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/web/netlify-cli/composition.nix b/pkgs/development/web/netlify-cli/composition.nix
diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
diff --git a/pkgs/development/web/netlify-cli/generate.sh b/pkgs/development/web/netlify-cli/generate.sh
diff --git a/pkgs/development/web/netlify-cli/netlify-cli.json b/pkgs/development/web/netlify-cli/netlify-cli.json
diff --git a/pkgs/development/web/netlify-cli/node-env.nix b/pkgs/development/web/netlify-cli/node-env.nix
diff --git a/pkgs/development/web/netlify-cli/node-packages.nix b/pkgs/development/web/netlify-cli/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4e8a468884c25e75505085ebf38843fd323ab604.patch
