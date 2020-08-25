From: =?utf-8?q?Lio=E6=9D=8E=E6=AC=A7?= <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alloy: enable build on Darwin
Date: Tue, 25 Aug 2020 00:12:43 +0000
Message-ID: <96216.patch.d7c8a477d05c@nixpkgs.nixlore.dev>
In-Reply-To: <96216@nixpkgs.nixlore.dev>
References: <96216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96216/commits/d7c8a477d05c06de39ff9d8e3e6599733c990663
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/alloy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
index ed91df066c3a..44a6d7329baa 100644
--- a/pkgs/development/tools/alloy/default.nix
+++ b/pkgs/development/tools/alloy/default.nix
@@ -44,7 +44,7 @@ let generic = { major, version, src }:
       homepage = "http://alloytools.org/";
       downloadPage = "http://alloytools.org/download.html";
       license = licenses.mit;
-      platforms = platforms.linux;
+      platforms = platforms.unix;
       maintainers = with maintainers; [ notbandali ];
     };
   };
