From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] easyeffects: add dependencies forgotten in 6.0.3 bump
Date: Thu, 14 Oct 2021 00:24:27 +0000
Message-ID: <141589.patch.c57f0ff44e8c@nixpkgs.nixlore.dev>
In-Reply-To: <141589@nixpkgs.nixlore.dev>
References: <141589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141589/commits/c57f0ff44e8ccf51a8dee159c8332ed695f197ea
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

loudness is back https://github.com/wwmm/easyeffects/blob/v6.0.2/CHANGELOG.md
---
 pkgs/applications/audio/easyeffects/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index fba589ed5b65..de0ac0d9859d 100644
--- a/pkgs/applications/audio/easyeffects/default.nix
+++ b/pkgs/applications/audio/easyeffects/default.nix
@@ -16,6 +16,7 @@
 , lilv
 , lsp-plugins
 , lv2
+, mda_lv2
 , meson
 , ninja
 , nlohmann_json
@@ -83,6 +84,7 @@ stdenv.mkDerivation rec {
       lv2Plugins = [
         calf # limiter, compressor exciter, bass enhancer and others
         lsp-plugins # delay
+        mda_lv2 # loudness
       ];
       ladspaPlugins = [
         rubberband # pitch shifting
