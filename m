From: "fedx-sudo" <fedx-sudo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pypsrp: init at 0.1.8
Date: Mon, 30 May 2022 18:13:46 +0000
Message-ID: <175505.patch.33917e55af3b@nixpkgs.nixlore.dev>
In-Reply-To: <175505@nixpkgs.nixlore.dev>
References: <175505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175505/commits/33917e55af3ba58f0d109a3c8bcbaaf519d612b4
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1132b6a8e6e6..fcaccdbb5421 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6392,6 +6392,8 @@ in {
 
   pyprecice = callPackage ../development/python-modules/pyprecice { };
 
+  pypsrp = callPackage ../development/python-modules/pypsrp { };
+
   phonopy = callPackage ../development/python-modules/phonopy { };
 
   phpserialize = callPackage ../development/python-modules/phpserialize { };
