From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] licenses: add GFSL
Date: Sun, 18 Jun 2023 17:46:26 +0000
Message-ID: <238456.patch.a2c3bc9df6e7@nixpkgs.nixlore.dev>
In-Reply-To: <238456@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456/commits/a2c3bc9df6e7bdd9b7ed49e4ccad9a9584667144
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index c13ff933f911..b402f8aac99d 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -506,6 +506,11 @@ in mkLicense lset) ({
     url = "http://www.schristiancollins.com/generaluser.php"; # license included in sources
   };
 
+  gfsl = {
+    fullName = "GUST Font Source License";
+    url = "http://www.gust.org.pl/fonts/licenses/GUST-FONT-SOURCE-LICENSE.txt";
+  };
+
   gpl1Only = {
     spdxId = "GPL-1.0-only";
     fullName = "GNU General Public License v1.0 only";
