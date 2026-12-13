From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ray: 2.60.0 -> 2.61.0
Date: Sun, 13 Dec 2026 09:02:42 +0000
Message-ID: <601752.patch.cbd0db3a545c@nixpkgs.nixlore.dev>
In-Reply-To: <601752@nixpkgs.nixlore.dev>
References: <601752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601752/commits/cbd0db3a545c9eb70f4a1238998d73d922553c85
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ray-project/ray/compare/ray-2.60.0...ray-2.61.0

Changelog: https://github.com/ray-project/ray/releases/tag/ray-2.61.0
---
 .../python-modules/ray/default.nix            | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
index 7ed4724cea69..0fb5b07b3fb5 100644
--- a/pkgs/development/python-modules/ray/default.nix
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -79,7 +79,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ray";
-  version = "2.60.0";
+  version = "2.61.0";
   format = "wheel";
 
   disabled = pythonAtLeast "3.15";
@@ -96,22 +96,22 @@ buildPythonPackage (finalAttrs: {
       # Results are in ./ray-hashes.nix
       hashes = {
         x86_64-linux = {
-          cp311 = "sha256-4if2sq+KtGJt2aNaWGCzOGQyXqE3OD1X+FTUY37j/qI=";
-          cp312 = "sha256-uVG0CWWUemNhWDCRa+BPJkQNI03h6aKdvyFV0D+prSo=";
-          cp313 = "sha256-f3+yCaLfN18UHo0OEy52RLjo7+OFW3D0hE+/sU6mZyw=";
-          cp314 = "sha256-DsP0SvKWHYytL41pm0cOL2hD1EPMxvQDlIru63etNcM=";
+          cp311 = "sha256-IOH7Qy+4z1KPVO2IY/4pbCu2HpRw2YCcK6juEsttt38=";
+          cp312 = "sha256-Pn7zml55rai/y0JqP92X6DpjoOTi8Dg+Xe/CIKM7h3g=";
+          cp313 = "sha256-JsZjZO+u8ysgMbdpw2qWhpaJs1BO2iwYVs5qxygaD80=";
+          cp314 = "sha256-rdz85ApG8k7jEKL7vB1cvbkwwJb/I/kLNxz8XfvH0Ss=";
         };
         aarch64-linux = {
-          cp311 = "sha256-1R1iPWr070n13ufTNAuVtEzcd0tqeWToYyrN/Oi576w=";
-          cp312 = "sha256-DwjHrwY1g7aL5V/quQ3QViVdTWiaN+Z7yU/K15gAop4=";
-          cp313 = "sha256-A7Bc4j0wnkwtFia/lDQ+Oj6eJvpMDSynC2b4a4TJfyY=";
-          cp314 = "sha256-sgIVpX+IeyA0Y9W4B0yLEzvOI66JyFUiufky3cWJMB8=";
+          cp311 = "sha256-lip8kCPBliHEQ10V/mcQvvXH+SBoP78rh7skucOMo5Y=";
+          cp312 = "sha256-a7uN71Hrn7RKcVax+tLaDx6jA2t8kjAvxXlNIHN/jVI=";
+          cp313 = "sha256-CHZ27qz1WCS+9WFKiUWB7k2UJ8Z/qDGsl5ycflKLiJU=";
+          cp314 = "sha256-wHx0fIcIujq6NsciHbhKxcQw1/rrJiF+21IP+ZCCs/g=";
         };
         aarch64-darwin = {
-          cp311 = "sha256-qkIHy/QIF9C/TjWqeTuKOphwCMNCwOjLzeGKbjG2uFo=";
-          cp312 = "sha256-ue49K9MhC5fi4lMEYzOhLghhfG+z5qH6wIJonWcJZgo=";
-          cp313 = "sha256-zPGU/1NM2ClNUrQyfRRXpcDWAfSMwchJyJjx1NvEQyg=";
-          cp314 = "sha256-Nn1u/noVZR11qgx1SFP4TvJ9kx1J68UxoweQKo5yiBE=";
+          cp311 = "sha256-jJqwM9aMOmMNgK+8Wq9Vum+oQORbXzol2/eMN6EPzc4=";
+          cp312 = "sha256-8Yhlnr3eNjTkbv5/3oy4q7q+GnXkCxR0bqlyzP7kMu0=";
+          cp313 = "sha256-lu5s7IMSJmr73E2FYrYO9I+F0Ozj3oGJbdqJMfpcj64=";
+          cp314 = "sha256-9lJZ4czOeO172OC9uTx/ag6j0jEr9iEmHJxV2B6RHgI=";
         };
       };
     in
