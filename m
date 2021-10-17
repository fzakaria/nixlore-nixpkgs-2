From: "Skye" <me@skye-c.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita-beta: 5.0.0-beta1 -> 5.0.0-beta2
Date: Sun, 17 Oct 2021 01:32:41 +0000
Message-ID: <141935.patch.61e46071436d@nixpkgs.nixlore.dev>
In-Reply-To: <141935@nixpkgs.nixlore.dev>
References: <141935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141935/commits/61e46071436d85dcca7164f12c4ca68c17604f5f
X-GitHub-Login: sky1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/krita/beta.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/krita/beta.nix b/pkgs/applications/graphics/krita/beta.nix
index 167a96050fd6..7733c1248fc2 100644
--- a/pkgs/applications/graphics/krita/beta.nix
+++ b/pkgs/applications/graphics/krita/beta.nix
@@ -1,7 +1,7 @@
 { callPackage, ... } @ args:
 
 callPackage ./generic.nix (args // {
-  version = "5.0.0-beta1";
+  version = "5.0.0-beta2";
   kde-channel = "unstable";
-  sha256 = "1p5l2vpsgcp4wajgn5rgjcyb8l5ickm1nkmfx8zzr4rnwjnyxdbm";
+  sha256 = "0hwh6k40f4kmwg14dy0vvm0m8cx8n0q67lrrc620da9mign3hjs7";
 })
