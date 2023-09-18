From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitter: mark vulnerable to CVE-2023-4863
Date: Mon, 18 Sep 2023 00:27:46 +0000
Message-ID: <255786.patch.68a57fffbdd8@nixpkgs.nixlore.dev>
In-Reply-To: <255786@nixpkgs.nixlore.dev>
References: <255786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255786/commits/68a57fffbdd89bd37ac4a4ccaa5c39cf49d75eeb
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/gitter/default.nix             | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/gitter/default.nix b/pkgs/applications/networking/instant-messengers/gitter/default.nix
index 04d8909f3d89..c36b91428fb9 100644
--- a/pkgs/applications/networking/instant-messengers/gitter/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gitter/default.nix
@@ -97,6 +97,7 @@ in stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.mit;
     maintainers = [ maintainers.imalison ];
+    knownVulnerabilities = [ "CVE-2023-4863" ];
     platforms = [ "x86_64-linux" ];
   };
 }
