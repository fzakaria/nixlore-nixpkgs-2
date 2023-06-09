From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] firefox: remove unused dir
Date: Fri, 09 Jun 2023 22:05:31 +0000
Message-ID: <236933.patch.467d6bbac2c6@nixpkgs.nixlore.dev>
In-Reply-To: <236933@nixpkgs.nixlore.dev>
References: <236933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236933/commits/467d6bbac2c60dd9338b60b19619ce0bdf688cc8
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index b9526fa4e737..18a418b5dbfb 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -381,8 +381,6 @@ let
         ${extraPrefs}
         EOF
 
-        mkdir -p $out/lib/${libName}/distribution/extensions
-
         #############################
         #                           #
         #   END EXTRA PREF CHANGES  #
