From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vsmtp: set platforms to platforms.linux
Date: Sat, 23 Jul 2022 08:03:15 +0000
Message-ID: <182552.patch.9a9427d9bf79@nixpkgs.nixlore.dev>
In-Reply-To: <182552@nixpkgs.nixlore.dev>
References: <182552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182552/commits/9a9427d9bf79d07896c7a78fe9581f43a1e6c429
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/vsmtp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mail/vsmtp/default.nix b/pkgs/servers/mail/vsmtp/default.nix
index dc3584ab03d8..0bbebc669306 100644
--- a/pkgs/servers/mail/vsmtp/default.nix
+++ b/pkgs/servers/mail/vsmtp/default.nix
@@ -44,6 +44,7 @@ rustPlatform.buildRustPackage rec {
     description = "A next-gen mail transfer agent (MTA) written in Rust";
     homepage = "https://viridit.com";
     license = licenses.gpl3Plus;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ nickcao ];
   };
 }
