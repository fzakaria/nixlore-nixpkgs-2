From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.20.184 -> 0.20.198
Date: Thu, 30 Dec 2021 17:08:07 +0000
Message-ID: <152751.patch.f8532705f821@nixpkgs.nixlore.dev>
In-Reply-To: <152751@nixpkgs.nixlore.dev>
References: <152751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152751/commits/f8532705f821774caf281fcdfe26c7670861b181
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index 076bd4dbdf43..87048f953fc0 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.20.184";
+  version = "0.20.198";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "Qp1yh1bPiJyZb5myPJJqOZAbrEHl/sD+PSLxjvrj0ho=";
+    sha256 = "sha256-uzlSNHiIA/rpVXDDbBO4nX0fe5EAQr9rb3udVR9duvQ=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
