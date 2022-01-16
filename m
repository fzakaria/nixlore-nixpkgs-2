From: "Ryan Lahfa" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Address PR comments (3)
Date: Sun, 16 Jan 2022 22:22:23 +0000
Message-ID: <155269.patch.9ec8aa3afa97@nixpkgs.nixlore.dev>
In-Reply-To: <155269@nixpkgs.nixlore.dev>
References: <155269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155269/commits/9ec8aa3afa977de05d1342700a48c5b0031a9c6d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/socketio-client/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/socketio-client/default.nix b/pkgs/development/python-modules/socketio-client/default.nix
index 5a1bdee59a8b..3bd6de160a6b 100644
--- a/pkgs/development/python-modules/socketio-client/default.nix
+++ b/pkgs/development/python-modules/socketio-client/default.nix
@@ -5,7 +5,9 @@
 , websocket-client
 , coverage
 , nose
-, fetchFromGitHub }:
+, fetchFromGitHub
+}:
+
 buildPythonPackage rec {
   pname = "socketio-client";
   version = "0.7.2";
