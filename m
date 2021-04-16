From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/video/srt-live-server/default.nix
Date: Fri, 16 Apr 2021 11:27:14 +0000
Message-ID: <119606.patch.b69bd023bf61@nixpkgs.nixlore.dev>
In-Reply-To: <119606@nixpkgs.nixlore.dev>
References: <119606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119606/commits/b69bd023bf61a9a8a7684cfeb874834af9f2fd60
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/srt-live-server/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/video/srt-live-server/default.nix b/pkgs/applications/video/srt-live-server/default.nix
index 07bbc44604f7..b4a66306493c 100644
--- a/pkgs/applications/video/srt-live-server/default.nix
+++ b/pkgs/applications/video/srt-live-server/default.nix
@@ -20,7 +20,6 @@ stdenv.mkDerivation rec {
     # https://github.com/Edward-Wu/srt-live-server/pull/94
     ./fix-insecure-printfs.patch
   ];
- 
   buildInputs = [ srt zlib ];
 
   makeFlags = [
