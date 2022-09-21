From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitstatus: set platforms.all
Date: Wed, 21 Sep 2022 21:32:45 +0000
Message-ID: <192312.patch.b80dc365f0cd@nixpkgs.nixlore.dev>
In-Reply-To: <192312@nixpkgs.nixlore.dev>
References: <192312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192312/commits/b80dc365f0cdb9f3102e30ef0e826a5f0fbca6d5
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/gitstatus/default.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix b/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix
index 7e56f28a81ea..4b669c27252e 100644
--- a/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix
@@ -86,5 +86,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/romkatv/gitstatus";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ mmlb hexa SuperSandro2000 ];
+    platforms = platforms.all;
   };
 }
