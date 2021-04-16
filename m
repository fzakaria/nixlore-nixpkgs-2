From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/video/srt-live-server/default.nix
Date: Fri, 16 Apr 2021 11:27:15 +0000
Message-ID: <119606.patch.3b503eaf216e@nixpkgs.nixlore.dev>
In-Reply-To: <119606@nixpkgs.nixlore.dev>
References: <119606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119606/commits/3b503eaf216e5b7783994dd8f61de609b07f9e0b
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/srt-live-server/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/srt-live-server/default.nix b/pkgs/applications/video/srt-live-server/default.nix
index b4a66306493c..e02d15a595bf 100644
--- a/pkgs/applications/video/srt-live-server/default.nix
+++ b/pkgs/applications/video/srt-live-server/default.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
     # https://github.com/Edward-Wu/srt-live-server/pull/94
     ./fix-insecure-printfs.patch
   ];
+
   buildInputs = [ srt zlib ];
 
   makeFlags = [
