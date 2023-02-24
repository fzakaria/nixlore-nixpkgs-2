From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/tests/gitea: align maintainers with gitea package
Date: Fri, 24 Feb 2023 13:09:50 +0000
Message-ID: <218020.patch.7f211c93eda9@nixpkgs.nixlore.dev>
In-Reply-To: <218020@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020/commits/7f211c93eda9929a8415a7e388fc95f488d7a0de
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitea.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index eb16c4742993..f7fc40f08cc7 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -34,8 +34,8 @@ let
     nameValuePair type (makeTest {
       name = "${giteaPackage.pname}-${type}";
       meta.maintainers = with maintainers; [
-        aanderse
-        kolaente
+        SuperSandro2000
+        techknowlogick
       ];
 
       nodes = {
