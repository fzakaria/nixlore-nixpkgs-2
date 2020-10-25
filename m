From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] octoprint: pin to feedparser5, setup.py requires feedparser<6
Date: Sun, 25 Oct 2020 08:50:27 +0000
Message-ID: <101635.patch.e8c06dab3c12@nixpkgs.nixlore.dev>
In-Reply-To: <101635@nixpkgs.nixlore.dev>
References: <101635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101635/commits/e8c06dab3c1273705137484238b7e8100671d95e
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index 82cdf18b4846..1d1777197eae 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -109,7 +109,7 @@ let
                 semantic-version
                 psutil
                 click
-                feedparser
+                feedparser5
                 future
                 websocket_client
                 wrapt
