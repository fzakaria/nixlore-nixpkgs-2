From: "ran xiao" <ben.xiao@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] remove curl as dep
Date: Wed, 19 Oct 2022 06:07:33 +0000
Message-ID: <196708.patch.38272d981103@nixpkgs.nixlore.dev>
In-Reply-To: <196708@nixpkgs.nixlore.dev>
References: <196708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196708/commits/38272d9811032aa7b80592a8ce1eabd12e8ccaab
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mediapipe/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
index ce486ab74f13..f1970fd95169 100644
--- a/pkgs/development/python-modules/mediapipe/default.nix
+++ b/pkgs/development/python-modules/mediapipe/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , fetchurl
-, curl
 , python3
 , pythonOlder
 , pythonAtLeast
