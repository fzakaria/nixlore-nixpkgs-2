From: "lize.live" <git@lize.live>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add devcontainers to main-programs
Date: Mon, 20 Mar 2023 00:39:11 +0000
Message-ID: <222114.patch.aae733ffbab0@nixpkgs.nixlore.dev>
In-Reply-To: <222114@nixpkgs.nixlore.dev>
References: <222114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222114/commits/aae733ffbab0724d79711c1b63737d20f606cd4b
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/main-programs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
index b571cb585ee8..b0cb2fa7241c 100644
--- a/pkgs/development/node-packages/main-programs.nix
+++ b/pkgs/development/node-packages/main-programs.nix
@@ -18,6 +18,7 @@
   "@astrojs/language-server" = "astro-ls";
   "@bitwarden/cli" = "bw";
   "@commitlint/cli" = "commitlint";
+  "@devcontainers/cli" = "devcontainers";
   "@forge/cli" = "forge";
   "@gitbeaker/cli" = "gitbeaker";
   "@google/clasp" = "clasp";
