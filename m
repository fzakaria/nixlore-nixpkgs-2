From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] spacegun: use workaround to deploy the project as a remote development project using the package-lock.json configuration
Date: Fri, 22 Jan 2021 21:46:18 +0000
Message-ID: <110545.patch.520203fe3044@nixpkgs.nixlore.dev>
In-Reply-To: <110545@nixpkgs.nixlore.dev>
References: <110545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110545/commits/520203fe3044b136119f80d58b6807fe90ec6873
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/spacegun/default.nix   |   13 +-
 .../cluster/spacegun/generate-dependencies.sh |    7 +
 .../cluster/spacegun/node-packages.nix        | 4531 +++++++----------
 .../networking/cluster/spacegun/package.json  |    3 -
 4 files changed, 1915 insertions(+), 2639 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/spacegun/package.json

[nixlore: this patch is 313409 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/cluster/spacegun/default.nix b/pkgs/applications/networking/cluster/spacegun/default.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh b/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh
diff --git a/pkgs/applications/networking/cluster/spacegun/node-packages.nix b/pkgs/applications/networking/cluster/spacegun/node-packages.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/package.json b/pkgs/applications/networking/cluster/spacegun/package.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/520203fe3044b136119f80d58b6807fe90ec6873.patch
