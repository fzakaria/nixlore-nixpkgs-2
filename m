From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/octoprint/default.nix
Date: Sat, 28 Jan 2023 18:39:34 +0000
Message-ID: <213201.patch.244a6fcc9b3b@nixpkgs.nixlore.dev>
In-Reply-To: <213201@nixpkgs.nixlore.dev>
References: <213201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213201/commits/244a6fcc9b3b1ad522e509c3b65caf19782ab5f4
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index 91c1480d33a9..12d0a5e38fe6 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -213,7 +213,6 @@ let
                 rm pytest.ini
               '';
 
-
               disabledTests = [
                 "test_check_setup" # Why should it be able to call pip?
               ] ++ lib.optionals stdenv.isDarwin [
