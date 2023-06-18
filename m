From: "WhiteBlackGoose" <wbg@angouri.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avalonia-ilspy: added mainProgram attribute
Date: Sun, 18 Jun 2023 07:40:36 +0000
Message-ID: <238375.patch.e19486fc3a2c@nixpkgs.nixlore.dev>
In-Reply-To: <238375@nixpkgs.nixlore.dev>
References: <238375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238375/commits/e19486fc3a2c4751982741b742d6afe3e39c77af
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/avalonia-ilspy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index f508cf566182..20914e1c90b3 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -95,5 +95,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ AngryAnt ];
+    mainProgram = "ILSpy";
   };
 }
