From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.opentelemetry-instrumentation: add natsukium as maintainer
Date: Mon, 24 Jul 2023 17:38:16 +0000
Message-ID: <245210.patch.027b70ed002f@nixpkgs.nixlore.dev>
In-Reply-To: <245210@nixpkgs.nixlore.dev>
References: <245210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245210/commits/027b70ed002ff31f5dbe7baebe2a0c7ab5256850
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opentelemetry-instrumentation/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
index c47b211a139c..8716ef4efede 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
@@ -51,6 +51,6 @@ buildPythonPackage rec {
     description = "Instrumentation Tools & Auto Instrumentation for OpenTelemetry Python";
     changelog = "https://github.com/open-telemetry/opentelemetry-python-contrib/releases/tag/${src.rev}";
     license = licenses.asl20;
-    maintainers = teams.deshaw.members;
+    maintainers = teams.deshaw.members ++ [ maintainers.natsukium ];
   };
 }
