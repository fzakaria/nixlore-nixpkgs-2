From: "Jelle Besseling" <jelle@pingiun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk-bootstrap: disable gtkSupport
Date: Sun, 27 Feb 2022 14:34:27 +0000
Message-ID: <162083.patch.b096dfdde33c@nixpkgs.nixlore.dev>
In-Reply-To: <162083@nixpkgs.nixlore.dev>
References: <162083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162083/commits/b096dfdde33c23518aed0cf1964323b0bb4b3c87
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/java-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index c8d9e85fbd77..5f8a39a55dc2 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -23,6 +23,7 @@ in {
       openjfx = openjfx11; /* need this despite next line :-( */
       enableJavaFX = false;
       headless = true;
+      gtkSupport = false;
     };
 
     mkAdoptopenjdk = path-linux: path-darwin: let
