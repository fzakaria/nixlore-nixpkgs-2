From: "tnichols217" <62992267+tnichols217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: remove host header restrictions for blob download
Date: Tue, 01 Aug 2023 21:17:06 +0000
Message-ID: <246647.patch.9bca13980fae@nixpkgs.nixlore.dev>
In-Reply-To: <246647@nixpkgs.nixlore.dev>
References: <246647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246647/commits/9bca13980fae8b6362646a4ce86a9eeabec23bf1
X-GitHub-Login: tnichols217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/davinci-resolve/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index bce79d704537..d6a8125f324c 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -99,7 +99,6 @@ let
 
         curl \
           --retry 3 --retry-delay 3 \
-          --header "Host: sw.cloud.blackmagicdesign.com" \
           --header "Upgrade-Insecure-Requests: 1" \
           --header "$USERAGENT" \
           --header "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8" \
