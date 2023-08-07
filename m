From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] trinitycore_rolling: TDB1007.23041 -> TDB1017.23101
Date: Mon, 07 Aug 2023 18:05:33 +0000
Message-ID: <247779.patch.5d0014729a4b@nixpkgs.nixlore.dev>
In-Reply-To: <247779@nixpkgs.nixlore.dev>
References: <247779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247779/commits/5d0014729a4bbf1b1ae80c003f930fe8eeff8c0f
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/trinitycore/434.nix     | 7 +++----
 pkgs/servers/trinitycore/rolling.nix | 6 +++---
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/trinitycore/434.nix b/pkgs/servers/trinitycore/434.nix
index cbefe12680ff..4b608be0d537 100644
--- a/pkgs/servers/trinitycore/434.nix
+++ b/pkgs/servers/trinitycore/434.nix
@@ -2,8 +2,7 @@
 
 callPackage ./generic.nix (args // {
   owner = "The-Cataclysm-Preservation-Project";
-  version = "TDB434.22011";
-  commit = "1a1f0b767dcbb75a526b8f8213e7360f14fa2b7d";
-  sha256 = "0286xcfbvs0bknpwkx7wn9i93r96afgv137rwww6cvhnx8lapya0";
-  broken = true; # requires openssl<3
+  version = "TDB434.22011-815"; # git describe --tags
+  commit = "bfd31d59c20f6130f1914ceb8b9b1f2d1e797bcd";
+  hash = "sha256-HgpsR7qtSvWoFDCJHDMKWK8k9L5dEFkcQ7K4OC5cu/g=";
 })
diff --git a/pkgs/servers/trinitycore/rolling.nix b/pkgs/servers/trinitycore/rolling.nix
index ad8abb847d9b..badf5eaa63aa 100644
--- a/pkgs/servers/trinitycore/rolling.nix
+++ b/pkgs/servers/trinitycore/rolling.nix
@@ -1,7 +1,7 @@
 { callPackage, ... } @ args:
 
 callPackage ./generic.nix (args // {
-  version = "TDB1007.23041";
-  commit = "1b588502e3afddb2312514d4ac9d87a9640e7dfd";
-  sha256 = "sha256-fqDsF6owdy6FRSS8BF9Z9ShrorM0dF5ilLBF18ghtt0=";
+  version = "TDB1017.23101";
+  commit = "f774c4e855b372676190279b2bc1ba12ed15f028";
+  hash = "sha256-fqDsF6owdy6FRSS8BF9Z9ShrorM0dF5ilLBF18ghtt0=";
 })
