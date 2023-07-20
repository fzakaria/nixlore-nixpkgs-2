From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice, libreoffice-fresh, libreoffice-still, libreoffice-qt: pin all LibreOffice to boost179 for now
Date: Thu, 20 Jul 2023 13:57:37 +0000
Message-ID: <244497.patch.2f497153dfdd@nixpkgs.nixlore.dev>
In-Reply-To: <244497@nixpkgs.nixlore.dev>
References: <244497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244497/commits/2f497153dfdd78a1ca432579d7407bd77cfa210e
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa0b23f68a95..956400cdebe5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32876,6 +32876,7 @@ with pkgs;
     harfbuzz = harfbuzz.override {
       withIcu = true; withGraphite2 = true;
     };
+    boost = boost179;
   };
 
   libreoffice-qt = lowPrio (callPackage ../applications/office/libreoffice/wrapper.nix {
