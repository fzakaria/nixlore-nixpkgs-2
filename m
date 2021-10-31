From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages: add pkgs. prefix
Date: Sun, 31 Oct 2021 13:26:01 +0000
Message-ID: <143998.patch.62453006868b@nixpkgs.nixlore.dev>
In-Reply-To: <143998@nixpkgs.nixlore.dev>
References: <143998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143998/commits/62453006868b0adfc8eb7fa0d3701cbab78d429c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/top-level/python-aliases.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 181be0ff4302..9197d3f0d54c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -86,8 +86,8 @@ mapAliases ({
   smmap2 = throw "smmap2 has been deprecated, use smmap instead."; # added 2020-03-14
   sphinxcontrib_plantuml = sphinxcontrib-plantuml; # added 2021-08-02
   sqlalchemy_migrate = sqlalchemy-migrate; # added 2021-10-28
-  topydo = throw "topydo was moved to topydo"; # added 2017-09-22
-  tvnamer = throw "tvnamer was moved to tvnamer"; # added 2021-07-05
+  topydo = throw "topydo was moved to pkgs.topydo"; # added 2017-09-22
+  tvnamer = throw "tvnamer was moved to pkgs.tvnamer"; # added 2021-07-05
   WazeRouteCalculator = wazeroutecalculator; # added 2021-09-29
   websocket_client = websocket-client; # added 2021-06-15
   zc-buildout221 = zc-buildout; # added 2021-07-21
