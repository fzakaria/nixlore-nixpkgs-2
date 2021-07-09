From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] psi-plus: remove extraCmakeFlags argument
Date: Fri, 09 Jul 2021 02:06:55 +0000
Message-ID: <129710.patch.f8c62c3ac183@nixpkgs.nixlore.dev>
In-Reply-To: <129710@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710/commits/f8c62c3ac1832783ad3233c782c7d372e61ce4b7
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/psi-plus/default.nix          | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index 51dd50ca147e..60556bbc7a40 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -30,8 +30,6 @@
 
 , enablePsiMedia ? false
 , pkg-config
-
-, extraCmakeFlags ? [ ] # In addition to existing ones
 }:
 
 assert builtins.elem (lib.toLower chatType) [
