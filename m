From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/m4acut/default.nix
Date: Sun, 24 Jan 2021 06:16:43 +0000
Message-ID: <110660.patch.22075f6e11df@nixpkgs.nixlore.dev>
In-Reply-To: <110660@nixpkgs.nixlore.dev>
References: <110660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110660/commits/22075f6e11dfc818bd1658665be6ce390601226f
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/m4acut/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/m4acut/default.nix b/pkgs/applications/audio/m4acut/default.nix
index 6dab4668b913..f3ceee9227c4 100644
--- a/pkgs/applications/audio/m4acut/default.nix
+++ b/pkgs/applications/audio/m4acut/default.nix
@@ -1,4 +1,5 @@
 { lib, stdenv, autoreconfHook, fetchFromGitHub, l-smash }:
+
 stdenv.mkDerivation rec {
   pname = "m4acut";
   version = "0.1.2";
