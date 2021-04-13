From: =?utf-8?q?Guillaume_Mass=C3=A9?= <masgui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sublime4: 4079 ->4102
Date: Tue, 13 Apr 2021 17:30:28 +0000
Message-ID: <119351.patch.f97c727a5e92@nixpkgs.nixlore.dev>
In-Reply-To: <119351@nixpkgs.nixlore.dev>
References: <119351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119351/commits/f97c727a5e92e1fe9473bf4129da83dcd943ca28
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sublime/4/packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/sublime/4/packages.nix b/pkgs/applications/editors/sublime/4/packages.nix
index 00a00ed038fa..506d6277117d 100644
--- a/pkgs/applications/editors/sublime/4/packages.nix
+++ b/pkgs/applications/editors/sublime/4/packages.nix
@@ -5,9 +5,9 @@ let
 in
   {
     sublime4-dev = common {
-      buildVersion = "4079";
+      buildVersion = "4102";
       dev = true;
-      x64sha256 = "8F4WlsV/MrenkA/NDm5z27S0IyVDWSNUdu+mZvYCYrM=";
-      aarch64sha256 = "ruOherOGFpDwr8NiTyRCflj0bXOT0tTDWvYbquDZXsw=";
+      x64sha256 = "1xbrh90aa785fg46iqhpxl87kxqlkfj467a8y93z4ydkhf80nwi9";
+      aarch64sha256 = "00km0fddlfjd7wbz0ci4fjd42aibfpdgxgaahs2bnknsza4nfhbq";
     } {};
   }
