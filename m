From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcmtk: enable tests
Date: Wed, 11 Jan 2023 22:07:33 +0000
Message-ID: <210261.patch.f3f51d06ad8d@nixpkgs.nixlore.dev>
In-Reply-To: <210261@nixpkgs.nixlore.dev>
References: <210261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210261/commits/f3f51d06ad8deda8c3bdab8708b72dd1b97e7be0
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/medicine/dcmtk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/medicine/dcmtk/default.nix b/pkgs/applications/science/medicine/dcmtk/default.nix
index 3b4361228635..878f62c666e2 100644
--- a/pkgs/applications/science/medicine/dcmtk/default.nix
+++ b/pkgs/applications/science/medicine/dcmtk/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
   # This is only needed until https://github.com/DCMTK/dcmtk/pull/75/files is merged
   patches = [ ./0001-Fix-cmake.patch ];
 
+  doCheck = true;
+
   meta = {
     description =
       "Collection of libraries and applications implementing large parts of the DICOM standard";
