From: "Ryan Lahfa" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Address PR comments (1)
Date: Sun, 16 Jan 2022 22:22:21 +0000
Message-ID: <155269.patch.308a74889358@nixpkgs.nixlore.dev>
In-Reply-To: <155269@nixpkgs.nixlore.dev>
References: <155269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155269/commits/308a7488935824b5201689417ad51933df73d802
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/socketio-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/socketio-client/default.nix b/pkgs/development/python-modules/socketio-client/default.nix
index 09bdf2e7be41..5a1bdee59a8b 100644
--- a/pkgs/development/python-modules/socketio-client/default.nix
+++ b/pkgs/development/python-modules/socketio-client/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "A socket.io client library for protocol 1.x";
     homepage = "https://github.com/invisibleroads/socketIO-client";
-    license = licenses.gpl3;
+    license = licenses.mit;
     maintainers = with maintainers; [ raitobezarius ];
   };
 }
