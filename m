From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vt-cli: add mainProgram
Date: Tue, 28 Feb 2023 13:18:50 +0000
Message-ID: <218805.patch.6ef8111cc762@nixpkgs.nixlore.dev>
In-Reply-To: <218805@nixpkgs.nixlore.dev>
References: <218805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218805/commits/6ef8111cc762e85ccc2a5fb57529fab1837f88bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vt-cli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/vt-cli/default.nix b/pkgs/tools/security/vt-cli/default.nix
index 26338528758a..3a549d7e6f1a 100644
--- a/pkgs/tools/security/vt-cli/default.nix
+++ b/pkgs/tools/security/vt-cli/default.nix
@@ -27,6 +27,7 @@ buildGoModule rec {
     homepage = "https://github.com/VirusTotal/vt-cli";
     changelog = "https://github.com/VirusTotal/vt-cli/releases/tag/${version}";
     license = licenses.asl20;
+    mainProgram = "vt";
     maintainers = with maintainers; [ dit7ya ];
   };
 }
