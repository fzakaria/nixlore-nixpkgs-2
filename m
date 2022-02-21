From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] https://github.com/NixOS/nixpkgs/pull/161158#pullrequestreview-903824138
Date: Mon, 21 Feb 2022 04:44:27 +0000
Message-ID: <161158.patch.8a1235f77511@nixpkgs.nixlore.dev>
In-Reply-To: <161158@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158/commits/8a1235f77511d8ca34c8bc74d7933de2faaef48c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 81cebed8804d..1945762c50df 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -76,11 +76,11 @@ let
           gnu = lib.systems.parse.abis.musl;
           gnueabi = lib.systems.parse.abis.musleabi;
           gnueabihf = lib.systems.parse.abis.musleabihf;
-          musleabi = lib.systems.parse.abis.musleabi;
-          musleabihf = lib.systems.parse.abis.musleabihf;
           gnuabin32 = lib.systems.parse.abis.muslabin32;
           gnuabi64 = lib.systems.parse.abis.muslabi64;
           # The following two entries ensure that this function is idempotent.
+          musleabi = lib.systems.parse.abis.musleabi;
+          musleabihf = lib.systems.parse.abis.musleabihf;
           muslabin32 = lib.systems.parse.abis.muslabin32;
           muslabi64 = lib.systems.parse.abis.muslabi64;
         }.${parsed.abi.name}
