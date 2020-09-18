From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] n8n: init at 0.96.0
Date: Fri, 18 Sep 2020 20:00:14 +0000
Message-ID: <98234.patch.b5ee81b8aa5e@nixpkgs.nixlore.dev>
In-Reply-To: <98234@nixpkgs.nixlore.dev>
References: <98234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98234/commits/b5ee81b8aa5ed191793a62bf96a7284ca6b2bf9c
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/n8n/default.nix  |   18 +
 .../networking/n8n/generate-dependencies.sh   |    8 +
 .../networking/n8n/node-composition.nix       |   17 +
 pkgs/applications/networking/n8n/node-env.nix |  542 ++
 .../networking/n8n/node-packages.nix          | 6929 +++++++++++++++++
 pkgs/applications/networking/n8n/package.json |    3 +
 pkgs/top-level/all-packages.nix               |    2 +
 7 files changed, 7519 insertions(+)
 create mode 100644 pkgs/applications/networking/n8n/default.nix
 create mode 100755 pkgs/applications/networking/n8n/generate-dependencies.sh
 create mode 100644 pkgs/applications/networking/n8n/node-composition.nix
 create mode 100644 pkgs/applications/networking/n8n/node-env.nix
 create mode 100644 pkgs/applications/networking/n8n/node-packages.nix
 create mode 100644 pkgs/applications/networking/n8n/package.json

[nixlore: this patch is 276578 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/n8n/default.nix b/pkgs/applications/networking/n8n/default.nix
diff --git a/pkgs/applications/networking/n8n/generate-dependencies.sh b/pkgs/applications/networking/n8n/generate-dependencies.sh
diff --git a/pkgs/applications/networking/n8n/node-composition.nix b/pkgs/applications/networking/n8n/node-composition.nix
diff --git a/pkgs/applications/networking/n8n/node-env.nix b/pkgs/applications/networking/n8n/node-env.nix
diff --git a/pkgs/applications/networking/n8n/node-packages.nix b/pkgs/applications/networking/n8n/node-packages.nix
diff --git a/pkgs/applications/networking/n8n/package.json b/pkgs/applications/networking/n8n/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b5ee81b8aa5ed191793a62bf96a7284ca6b2bf9c.patch
