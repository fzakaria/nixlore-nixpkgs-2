From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rbw: add marsam to maintainers
Date: Sat, 17 Oct 2020 18:27:59 +0000
Message-ID: <100858.patch.e2591b03fb1e@nixpkgs.nixlore.dev>
In-Reply-To: <100858@nixpkgs.nixlore.dev>
References: <100858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100858/commits/e2591b03fb1e09ae76446dffc33e8938a757e1c4
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rbw/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/rbw/default.nix b/pkgs/tools/security/rbw/default.nix
index c8a55e3c25e6..9e778a636c15 100644
--- a/pkgs/tools/security/rbw/default.nix
+++ b/pkgs/tools/security/rbw/default.nix
@@ -73,6 +73,6 @@ rustPlatform.buildRustPackage rec {
     description = "Unofficial command line client for Bitwarden";
     homepage = "https://crates.io/crates/rbw";
     license = licenses.mit;
-    maintainers = with maintainers; [ albakham luc65r ];
+    maintainers = with maintainers; [ albakham luc65r marsam ];
   };
 }
