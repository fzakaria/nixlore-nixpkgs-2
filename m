From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imgproxy: add CVE-2023-30019 to knownVulnerabilities
Date: Sun, 28 May 2023 18:23:57 +0000
Message-ID: <234662.patch.e20d8486c9ef@nixpkgs.nixlore.dev>
In-Reply-To: <234662@nixpkgs.nixlore.dev>
References: <234662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234662/commits/e20d8486c9ef54f2c1aeb5e69064b8b1abe84c48
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/imgproxy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/imgproxy/default.nix b/pkgs/servers/imgproxy/default.nix
index b12afc005fe4..750111bb5f24 100644
--- a/pkgs/servers/imgproxy/default.nix
+++ b/pkgs/servers/imgproxy/default.nix
@@ -28,5 +28,8 @@ buildGoModule rec {
     homepage = "https://imgproxy.net";
     license = licenses.mit;
     maintainers = with maintainers; [ paluh ];
+    knownVulnerabilities = [
+      "CVE-2023-30019"
+    ];
   };
 }
