From: "Felix Singer" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] graphviz: 2.47.3 -> 2.49.3 (#143231)
Date: Fri, 05 Nov 2021 10:31:15 +0000
Message-ID: <144730.patch.f43dc5431ee1@nixpkgs.nixlore.dev>
In-Reply-To: <144730@nixpkgs.nixlore.dev>
References: <144730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144730/commits/f43dc5431ee188eef1dafb3792628a6fa739c445
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/tools/graphics/graphviz/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/graphics/graphviz/default.nix b/pkgs/tools/graphics/graphviz/default.nix
index 5031aad7480d..6dc9e1861ac8 100644
--- a/pkgs/tools/graphics/graphviz/default.nix
+++ b/pkgs/tools/graphics/graphviz/default.nix
@@ -1,5 +1,5 @@
 import ./base.nix rec {
-  rev = "887cd2207e6858ff2c0fe6e461dd309a435c8d5a"; # use rev as tags have disappeared before
-  version = "2.47.3";
-  sha256 = "sha256-WUu3eAycG/oHTnT7HiZvf0B45I8miYolwRi9fHfA3uA=";
- }
+  rev = "3425dae078262591d04fec107ec71ab010651852"; # use rev as tags have disappeared before
+  version = "2.49.3";
+  sha256 = "1qvyjly7r1ihacdvxq0r59l4csr09sc05palpshzqsiz2wb1izk0";
+}
