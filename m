From: "Seppe Soete" <info@seppesoete.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runescape-launcher: updated sha256sum
Date: Fri, 22 Apr 2022 22:11:31 +0000
Message-ID: <169860.patch.4b7bf50af7dd@nixpkgs.nixlore.dev>
In-Reply-To: <169860@nixpkgs.nixlore.dev>
References: <169860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169860/commits/4b7bf50af7ddc1554eb9a1c96b7c703f787ceb6e
X-GitHub-Login: SeppeSoete
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/runescape-launcher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/runescape-launcher/default.nix b/pkgs/games/runescape-launcher/default.nix
index 8b678d792fcb..5730174b546c 100644
--- a/pkgs/games/runescape-launcher/default.nix
+++ b/pkgs/games/runescape-launcher/default.nix
@@ -12,7 +12,7 @@ let
 
     src = fetchurl {
       url = "https://content.runescape.com/downloads/ubuntu/pool/non-free/r/${pname}/${pname}_${version}_amd64.deb";
-      sha256 = "0r5v1pwh0aas31b1d3pkrc8lqmqz9b4fml2b4kxmg5xzp677h271";
+      sha256 = "12d9nmzkipsms6nyrkbncgpjwngkg6lfj68qc5mxdrb81ns4zsp3";
     };
 
     nativeBuildInputs = [
