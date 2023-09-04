From: "tnichols217" <62992267+tnichols217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] davinci-resolve: remove host header restrictions for blob download
Date: Mon, 04 Sep 2023 07:03:47 +0000
Message-ID: <253230.patch.e03eca74ed2b@nixpkgs.nixlore.dev>
In-Reply-To: <253230@nixpkgs.nixlore.dev>
References: <253230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253230/commits/e03eca74ed2b242c8df888f362d35cf45fab7349
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9bca13980fae8b6362646a4ce86a9eeabec23bf1)
---
 pkgs/applications/video/davinci-resolve/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index bce79d7045376..d6a8125f324c9 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -99,7 +99,6 @@ let
 
         curl \
           --retry 3 --retry-delay 3 \
-          --header "Host: sw.cloud.blackmagicdesign.com" \
           --header "Upgrade-Insecure-Requests: 1" \
           --header "$USERAGENT" \
           --header "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8" \
