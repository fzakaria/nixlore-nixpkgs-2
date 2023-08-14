From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gst123: add `meta.mainProgram`
Date: Mon, 14 Aug 2023 17:08:33 +0000
Message-ID: <249160.patch.62647e77e7f9@nixpkgs.nixlore.dev>
In-Reply-To: <249160@nixpkgs.nixlore.dev>
References: <249160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249160/commits/62647e77e7f9cfeda8de814afc042026fc570152
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gst123/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/gst123/default.nix b/pkgs/applications/audio/gst123/default.nix
index 7262755b80d7..f6f4d11ca705 100644
--- a/pkgs/applications/audio/gst123/default.nix
+++ b/pkgs/applications/audio/gst123/default.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "GStreamer based command line media player";
     homepage = "https://space.twc.de/~stefan/gst123.php";
     license = licenses.lgpl2Plus;
+    mainProgram = "gst123";
     maintainers = with maintainers; [ swesterfeld ];
     inherit (ncurses.meta) platforms;
     broken = stdenv.isDarwin;
