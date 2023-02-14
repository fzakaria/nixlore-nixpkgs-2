From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmvg: unstable-2022-12-30 -> unstable-2023-02-04
Date: Tue, 14 Feb 2023 13:42:38 +0000
Message-ID: <216312.patch.93ea074147b9@nixpkgs.nixlore.dev>
In-Reply-To: <216312@nixpkgs.nixlore.dev>
References: <216312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216312/commits/93ea074147b9e46adbe03ff73450efa05e006351
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/openmvg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
index 9bd4cf12db03..9e7bbe89a0e1 100644
--- a/pkgs/applications/science/misc/openmvg/default.nix
+++ b/pkgs/applications/science/misc/openmvg/default.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "openmvg";
     repo = "openmvg";
-    rev = "e1bbfe801986cd7171f36443a1573b0f69f3702d";
-    sha256 = "sha256-DngfmejNFw5pogTo7Ec5aUey2LUQIojvJybLmtCfvVY=";
+    rev = "06c4266acf3378d646232d530a78b1cd4717dda8";
+    sha256 = "sha256-02+4/ZTCvqHIh9Ookaly+20pnnhGoUQpQpTWIrfPR9E=";
     fetchSubmodules = true;
   };
 
