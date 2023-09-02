From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flyway: add changelog to meta
Date: Sat, 02 Sep 2023 16:50:25 +0000
Message-ID: <252974.patch.9d4f92cbf436@nixpkgs.nixlore.dev>
In-Reply-To: <252974@nixpkgs.nixlore.dev>
References: <252974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252974/commits/9d4f92cbf4364f145e055d27b35d75d90031e4e0
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/flyway/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/flyway/default.nix b/pkgs/development/tools/flyway/default.nix
index d480bf5a37144..ed0303713020c 100644
--- a/pkgs/development/tools/flyway/default.nix
+++ b/pkgs/development/tools/flyway/default.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     downloadPage = "https://github.com/flyway/flyway";
     homepage = "https://flywaydb.org/";
+    changelog = "https://documentation.red-gate.com/fd/release-notes-for-flyway-engine-179732572.html";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.asl20;
     platforms = platforms.unix;
