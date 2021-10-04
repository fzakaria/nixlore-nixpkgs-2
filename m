From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Long description in longDescription
Date: Mon, 04 Oct 2021 17:43:40 +0000
Message-ID: <140504.patch.334f3b167696@nixpkgs.nixlore.dev>
In-Reply-To: <140504@nixpkgs.nixlore.dev>
References: <140504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140504/commits/334f3b16769670d7a69aefe17ad28d0d11674cd1
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/urbackup-client/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/backup/urbackup-client/default.nix b/pkgs/applications/backup/urbackup-client/default.nix
index 28bf4384fdfc..16ae8fcf3e89 100644
--- a/pkgs/applications/backup/urbackup-client/default.nix
+++ b/pkgs/applications/backup/urbackup-client/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "An easy to setup Open Source client/server backup system";
+    longDescription = "An easy to setup Open Source client/server backup system, that through a combination of image and file backups accomplishes both data safety and a fast restoration time";
     homepage = "https://www.urbackup.org/index.html";
     license = licenses.agpl3;
     platforms = platforms.linux;
