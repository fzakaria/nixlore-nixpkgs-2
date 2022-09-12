From: =?utf-8?q?Adrian_Sad=C5=82ocha?= <adrian@sadlocha.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rsstail: add Necior to maintainers
Date: Mon, 12 Sep 2022 21:19:25 +0000
Message-ID: <190979.patch.e62fa8b57f63@nixpkgs.nixlore.dev>
In-Reply-To: <190979@nixpkgs.nixlore.dev>
References: <190979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190979/commits/e62fa8b57f633aef1d554ff5577441ddbfad5193
X-GitHub-Login: Necior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/feedreaders/rsstail/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/feedreaders/rsstail/default.nix b/pkgs/applications/networking/feedreaders/rsstail/default.nix
index ea1566cd6974..dd63a377ee63 100644
--- a/pkgs/applications/networking/feedreaders/rsstail/default.nix
+++ b/pkgs/applications/networking/feedreaders/rsstail/default.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation {
     '';
     homepage = "http://www.vanheusden.com/rsstail/";
     license = licenses.gpl2Plus;
+    maintainers = [ maintainers.Necior ];
     platforms = platforms.unix;
   };
 }
