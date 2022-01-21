From: "Taha Gharib" <xrcrod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bukut: fix incorrect sha256 hash
Date: Fri, 21 Jan 2022 20:14:05 +0000
Message-ID: <156093.patch.bf647eb89d96@nixpkgs.nixlore.dev>
In-Reply-To: <156093@nixpkgs.nixlore.dev>
References: <156093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156093/commits/bf647eb89d966a24c3930ddfe74e1f63d4cb4fc1
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bukut/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/bukut/default.nix b/pkgs/applications/misc/bukut/default.nix
index d6543e8e0a7d..0e38afe7955c 100644
--- a/pkgs/applications/misc/bukut/default.nix
+++ b/pkgs/applications/misc/bukut/default.nix
@@ -8,7 +8,7 @@ with python3.pkgs; buildPythonApplication rec {
     owner = "peterjschroeder";
     repo = "bukut";
     rev = "v${version}";
-    sha256 = "sha256-MCAyMvzXnC7QSpWeG7qorK4JmRBMzG3eGsp5YpKmVjg=";
+    sha256 = "sha256-Hp9/tSdRNAoll/fYNJuhYC7cgy5AK3PUtYUsS6zsz1Y=";
   };
 
   propagatedBuildInputs = [
