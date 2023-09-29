From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! fix hash
Date: Fri, 29 Sep 2023 13:26:10 +0000
Message-ID: <258038.patch.175688a60470@nixpkgs.nixlore.dev>
In-Reply-To: <258038@nixpkgs.nixlore.dev>
References: <258038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258038/commits/175688a604701ad7b9272fd7ccecd19668bcc074
X-GitHub-Login: arthuraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/deriving/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/deriving/default.nix b/pkgs/development/coq-modules/deriving/default.nix
index 291a2117bb59..9addbedb3643 100644
--- a/pkgs/development/coq-modules/deriving/default.nix
+++ b/pkgs/development/coq-modules/deriving/default.nix
@@ -14,7 +14,7 @@ mkCoqDerivation {
 
   releaseRev = v: "v${v}";
 
-  release."0.2.0".sha256 = "sha256-t+4WMwzXvr/yxJ4jM9Ie9Mfv6yrKeJGgg4ltIxUOMLg=";
+  release."0.2.0".sha256 = "sha256-xPsuEayHstjF0PGFJZJ+5cm0oMUrpoGLXN23op97vjM=";
   release."0.1.1".sha256 = "sha256-Gu8aInLxTXfAFE0/gWRYI046Dx3Gv1j1+gx92v/UnPI=";
   release."0.1.0".sha256 = "sha256:11crnjm8hyis1qllkks3d7r07s1rfzwvyvpijya3s6iqfh8c7xwh";
 
