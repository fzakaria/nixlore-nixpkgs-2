From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tinyssh: fix typo
Date: Fri, 06 Jan 2023 09:52:03 +0000
Message-ID: <209280.patch.689dcad9ad01@nixpkgs.nixlore.dev>
In-Reply-To: <209280@nixpkgs.nixlore.dev>
References: <209280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209280/commits/689dcad9ad013ca264cc5bc7938332df570e02dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tinyssh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/tinyssh/default.nix b/pkgs/tools/networking/tinyssh/default.nix
index 21d1f73851dc..a6f7b77be91f 100644
--- a/pkgs/tools/networking/tinyssh/default.nix
+++ b/pkgs/tools/networking/tinyssh/default.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/janmojzis/tinyssh/releases/tag/${version}";
     license = licenses.cc0;
     platforms = platforms.unix;
-    maintainers = with maintainers: [ kaction ];
+    maintainers = with maintainers; [ kaction ];
   };
 }
