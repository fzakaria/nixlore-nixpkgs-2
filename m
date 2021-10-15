From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] netlify-cli: Generate code with update.sh
Date: Fri, 15 Oct 2021 19:56:49 +0000
Message-ID: <141799.patch.6b09d86b7b6a@nixpkgs.nixlore.dev>
In-Reply-To: <141799@nixpkgs.nixlore.dev>
References: <141799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141799/commits/6b09d86b7b6a360e54dff7e1017d6b7c8e3e2c10
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web/netlify-cli/composition.nix           |    17 +
 .../web/netlify-cli/netlify-cli.json          |     7 +
 pkgs/development/web/netlify-cli/node-env.nix |   573 +
 .../web/netlify-cli/node-packages.nix         | 12318 ++++++++++++++++
 4 files changed, 12915 insertions(+)
 create mode 100644 pkgs/development/web/netlify-cli/composition.nix
 create mode 100644 pkgs/development/web/netlify-cli/netlify-cli.json
 create mode 100644 pkgs/development/web/netlify-cli/node-env.nix
 create mode 100644 pkgs/development/web/netlify-cli/node-packages.nix

[nixlore: this patch is 502387 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/web/netlify-cli/composition.nix b/pkgs/development/web/netlify-cli/composition.nix
diff --git a/pkgs/development/web/netlify-cli/netlify-cli.json b/pkgs/development/web/netlify-cli/netlify-cli.json
diff --git a/pkgs/development/web/netlify-cli/node-env.nix b/pkgs/development/web/netlify-cli/node-env.nix
diff --git a/pkgs/development/web/netlify-cli/node-packages.nix b/pkgs/development/web/netlify-cli/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6b09d86b7b6a360e54dff7e1017d6b7c8e3e2c10.patch
