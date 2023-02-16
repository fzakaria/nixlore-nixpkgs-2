From: "Thomas Le Duc" <dev@tleduc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uair: 0.4.0 -> 0.5.1
Date: Thu, 16 Feb 2023 07:14:35 +0000
Message-ID: <216603.patch.4e3fef78deb6@nixpkgs.nixlore.dev>
In-Reply-To: <216603@nixpkgs.nixlore.dev>
References: <216603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216603/commits/4e3fef78deb697bd01e56e3c68f393c3c214b584
X-GitHub-Login: thled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/uair/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/uair/default.nix b/pkgs/tools/misc/uair/default.nix
index cdada5e4697f..90036a6b4576 100644
--- a/pkgs/tools/misc/uair/default.nix
+++ b/pkgs/tools/misc/uair/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "uair";
-  version = "v0.4.0";
+  version = "v0.5.1";
 
   src = fetchFromGitHub {
     owner = "metent";
     repo = pname;
     rev = version;
-    hash = "sha256-xGPc371Dfo455rnfacXVDgC9SXU5s8jqw4ttSCBqWyk=";
+    hash = "sha256-qxfdKU3SFGVpp3OG0m+0qDvs5cB2bAaTF8+K6zwXRnI=";
   };
 
-  cargoHash = "sha256-tHcMR8ExIlzYZzacBYyyk2d5by20jG4ihM0yU0K6Xhg=";
+  cargoHash = "sha256-XmEbXzpynkUPXywaf4wPcWq9zf3gNOHkcVr2jz3WNnc=";
 
   nativeBuildInputs = [ installShellFiles scdoc ];
 
