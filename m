From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: regenerate component-packages
Date: Fri, 02 Oct 2020 11:49:49 +0000
Message-ID: <99380.patch.a51704025140@nixpkgs.nixlore.dev>
In-Reply-To: <99380@nixpkgs.nixlore.dev>
References: <99380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99380/commits/a517040251407525e6612c6663b90b5e1a0c7d32
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index f63a191fe492..21fe6e0d0039 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4,7 +4,7 @@
 {
   version = "0.115.6";
   components = {
-    "abode" = ps: with ps; [ ]; # missing inputs: abodepy
+    "abode" = ps: with ps; [ abodepy ];
     "accuweather" = ps: with ps; [ ]; # missing inputs: accuweather
     "acer_projector" = ps: with ps; [ pyserial ];
     "acmeda" = ps: with ps; [ ]; # missing inputs: aiopulse
