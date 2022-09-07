From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamerpresenter-poppler: 0.2.2 -> 0.2.3
Date: Wed, 07 Sep 2022 10:58:05 +0000
Message-ID: <190117.patch.90af4bb43863@nixpkgs.nixlore.dev>
In-Reply-To: <190117@nixpkgs.nixlore.dev>
References: <190117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190117/commits/90af4bb4386396c56ee93abd227f9aa745ddd992
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/beamerpresenter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
index c716323d4fcc..9f3d59e39575 100644
--- a/pkgs/applications/office/beamerpresenter/default.nix
+++ b/pkgs/applications/office/beamerpresenter/default.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation rec {
   pname = "beamerpresenter";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "stiglers-eponym";
     repo = "BeamerPresenter";
     rev = "v${version}";
-    sha256 = "16v263nnnipih3lxg95rmwz0ihnvpl4n1wlj9r6zavnspzlp9dvb";
+    sha256 = "sha256-RhWHXRn2MsQXiwrZiLPx6yPERHF4fmThs9UfI0EELdk=";
   };
 
   nativeBuildInputs = [
