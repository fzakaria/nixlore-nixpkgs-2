From: "Yury Bulka" <setthemfree@privacyrequired.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] obs-gstreamer: add myself to maintainers
Date: Tue, 28 Jul 2020 10:23:51 +0000
Message-ID: <94067.patch.da74d0773374@nixpkgs.nixlore.dev>
In-Reply-To: <94067@nixpkgs.nixlore.dev>
References: <94067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94067/commits/da74d0773374a34a932d59eb330719d714ed1e20
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 10 ++++++++++
 pkgs/applications/video/obs-studio/obs-gstreamer.nix |  1 +
 2 files changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8c901162e5e9..e6072dff15d4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8919,6 +8919,16 @@
     githubId = 687198;
     name = "Yuri Aisaka";
   };
+  yurkobb = {
+    name = "Yury Bulka";
+    email = "setthemfree@privacyrequired.com";
+    github = "yurkobb";
+    githubId = 479389;
+    keys = [{
+      longkeyid = "rsa4096/0xD834635CA9470CA2";
+      fingerprint = "36DD 7515 B47D E2C9 9057  D440 D834 635C A947 0CA2";
+    }];
+  };
   yurrriq = {
     email = "eric@ericb.me";
     github = "yurrriq";
diff --git a/pkgs/applications/video/obs-studio/obs-gstreamer.nix b/pkgs/applications/video/obs-studio/obs-gstreamer.nix
index 57b9b14336ac..21ca085e7b2f 100644
--- a/pkgs/applications/video/obs-studio/obs-gstreamer.nix
+++ b/pkgs/applications/video/obs-studio/obs-gstreamer.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     description = "GStreamer OBS Studio plugin";
     homepage = "https://github.com/fzwoch/obs-gstreamer";
     license = licenses.gpl2;
+    maintainers = with maintainers; [ yurkobb ];
     platforms = [ "x86_64-linux" "i686-linux" ];
   };
 }
