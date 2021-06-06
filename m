From: "Maciej Lewkowicz" <76665259+c0d33p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Release instead of update
Date: Sun, 06 Jun 2021 20:40:09 +0000
Message-ID: <126008.patch.36e66916b8c6@nixpkgs.nixlore.dev>
In-Reply-To: <126008@nixpkgs.nixlore.dev>
References: <126008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126008/commits/36e66916b8c62a6f91c9bae1753de320c04c1af6
X-GitHub-Login: c0d33p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/gns3/server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
index 4d621cf118bd..8eedcaa06556 100644
--- a/pkgs/applications/networking/gns3/server.nix
+++ b/pkgs/applications/networking/gns3/server.nix
@@ -22,7 +22,7 @@ in python.pkgs.buildPythonPackage {
     sha256 = sha256Hash;
   };
 
-  # postPatch replacements should be removed on the update.
+  # postPatch replacements should be removed on the release.
   postPatch = ''
     substituteInPlace requirements.txt \
       --replace "aiohttp==3.6.2" "aiohttp>=3.6.2" \
