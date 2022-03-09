From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] libretro: unstable-2022-03-09 -> unstable-2022-04-05
Date: Wed, 09 Mar 2022 20:15:32 +0000
Message-ID: <163497.patch.fea4c06edeed@nixpkgs.nixlore.dev>
In-Reply-To: <163497@nixpkgs.nixlore.dev>
References: <163497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163497/commits/fea4c06edeed4ba4ff899c15b76fa713043d3637
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |   2 +-
 .../emulators/retroarch/hashes.json           | 168 +++++++++---------
 2 files changed, 85 insertions(+), 85 deletions(-)

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 577c470c1605..ddf81d9066c5 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -55,7 +55,7 @@ let
     , license
     , src ? (getCoreSrc core)
     , broken ? false
-    , version ? "unstable-2022-03-09"
+    , version ? "unstable-2022-04-05"
     , platforms ? retroarch.meta.platforms
       # The resulting core file is based on core name
       # Setting `normalizeCore` to `true` will convert `-` to `_` on the core filename
diff --git a/pkgs/applications/emulators/retroarch/hashes.json b/pkgs/applications/emulators/retroarch/hashes.json
index 3c939fdf046f..7e5ecbe1a230 100644
--- a/pkgs/applications/emulators/retroarch/hashes.json
+++ b/pkgs/applications/emulators/retroarch/hashes.json
@@ -2,8 +2,8 @@
     "atari800": {
         "owner": "libretro",
         "repo": "libretro-atari800",
-        "rev": "478a8ec99a7f8436a39d5ac193c5fe313233ee7b",
-        "sha256": "LJpRegJVR2+sS1UmTTpVest0rMrNDBMXmj/jRFVglWI="
+        "rev": "beab30e7ea10b7ed14d0514064f47d16f76cd995",
+        "sha256": "r9MsnasNhhYdFyr2VHJXkTXssB5U00JW6wN/+i+SNUk="
     },
     "beetle-gba": {
         "owner": "libretro",
@@ -14,8 +14,8 @@
     "beetle-lynx": {
         "owner": "libretro",
         "repo": "beetle-lynx-libretro",
-        "rev": "26d94696eb005499d981970f052fdd7beda12c1e",
-        "sha256": "BUt8a/qFOIJezmTBQPha0VV1mW5CTkvB6DqzVVMBgQI="
+        "rev": "de0d520d679cb92767876d4e98da908b1ea6a2d6",
+        "sha256": "BszU5bnlHBOwQSZOM9P4WIP863rS5RluNWvGBFxqzYs="
     },
     "beetle-ngp": {
         "owner": "libretro",
@@ -44,8 +44,8 @@
     "beetle-saturn": {
         "owner": "libretro",
         "repo": "beetle-saturn-libretro",
-        "rev": "e6ba71f8bcc647b646d94dec812b24d00c41cf3f",
-        "sha256": "tDbV+CsDr4bowBbJ/C8J9scfCryTAXxz58pGaUHU5yU="
+        "rev": "ae30f29e340a00b33e38df85ceaa599151a47cd7",
+        "sha256": "nc239PRM/TfkZMWm4Zl5kSoZBQcrMcMudupvCJtTBlc="
     },
     "beetle-snes": {
         "owner": "libretro",
@@ -62,8 +62,8 @@
     "beetle-vb": {
         "owner": "libretro",
         "repo": "beetle-vb-libretro",
-        "rev": "2ebf072fc4c00d428142f8073d4bef94de78b973",
-        "sha256": "e46G5AiSA3QEvNhiMIX8huw33XC10byV3Rksu0kj5Rg="
+        "rev": "a91437af0879124aa00b6cb30ca1189f2c84b7cb",
+        "sha256": "ryahr/g6PDvUKCPkF1D8xozNGNCa4bLw63b5Ra9Vsfo="
     },
     "beetle-wswan": {
         "owner": "libretro",
@@ -98,14 +98,14 @@
     "bsnes-mercury": {
         "owner": "libretro",
         "repo": "bsnes-mercury",
-        "rev": "96455ef8dab27a44ffc2dd9ab4f859464423017b",
-        "sha256": "sCowNiCp+g5w8Tgfrj5zf/L1cjPLUK1kGmGmH8mtBkU="
+        "rev": "60431e0507c3492c4d6e4f950c4e551fe4e7e57d",
+        "sha256": "EAvBEFY0I4960DohDOShgu0Jfnww9B6bf6wPxVi7Ogg="
     },
     "citra": {
         "owner": "libretro",
         "repo": "citra",
-        "rev": "60406d34ed9c0e04a29eb0b83089e727a72162b9",
-        "sha256": "t25ekNUCPoj76fzIXfMvBO1kAJi8FsqxIi+0l9w2OtA=",
+        "rev": "44e01f99016008eff18bc7a28234d1098382358d",
+        "sha256": "iUp8O0hGCyrbVGoKb95Z3MuFlEzjvaLhgWxo8hAOLIk=",
         "fetchSubmodules": true,
         "leaveDotGit": true,
         "deepClone": true
@@ -122,8 +122,8 @@
     "desmume": {
         "owner": "libretro",
         "repo": "desmume",
-        "rev": "7ea0fc96804fcd9c8d33e8f76cf64b1be50cc5ea",
-        "sha256": "4S/CirRVOBN6PVbato5X5fu0tBn3Fu5FEAbdf3TBqng="
+        "rev": "7b16293ebb8e272ce28d62efc39573b129cea61d",
+        "sha256": "WTUA0iOG5E8OuHjd+qbd4C5BoaN4WFYetPGj9r7CDpI="
     },
     "desmume2015": {
         "owner": "libretro",
@@ -134,38 +134,38 @@
     "dolphin": {
         "owner": "libretro",
         "repo": "dolphin",
-        "rev": "6f22ef47d180aeffac69942a205f79f20b2c8892",
-        "sha256": "zXKciPeqYng04HjPimmxcm9c6+K90PGumuke/lXmldc="
+        "rev": "61475de768fb7457128853656e53a942aedd79fe",
+        "sha256": "pInezsAtzVanlGHCQKraaqzWXWDYf/v5YYE7BS5yOAk="
     },
     "dosbox": {
         "owner": "libretro",
         "repo": "dosbox-libretro",
-        "rev": "aa71b67d54eaaf9e41cdd3cb5153d9cff0ad116e",
-        "sha256": "L0Y67UROjldnXUlLQ+Xbd7RHLb96jDxlB/k+LR9Kbas="
+        "rev": "1aff406faed3cfde5c1b658bacd9f8f639915912",
+        "sha256": "qRUXYd4oWRUFGAezs9Un+Avpx5Rwu1Ngjc80R5gise0="
     },
     "eightyone": {
         "owner": "libretro",
         "repo": "81-libretro",
-        "rev": "86d7d5afe98f16006d4b1fdb99d281f1d7ea6b2f",
-        "sha256": "QN7anzqv1z8SgY8dlkjr8Ns7reGWc7hTneiRmorXZSk="
+        "rev": "6aba19246c1ec08f3de5659b2dbc3277ec6bfb97",
+        "sha256": "2G6NkNlvqvP5RM35ydppnr2/RRbeiIpM2HKOpt8PkgU="
     },
     "fbalpha2012": {
         "owner": "libretro",
         "repo": "fbalpha2012",
-        "rev": "23f98fc7cf4f2f216149c263cf5913d2e28be8d4",
-        "sha256": "dAInW6tTV7oXcPhKMnHWcmQaWQCTqRrYHD2yuaI1I1w="
+        "rev": "7f8860543a81ba79c0e1ce1aa219af44568c628a",
+        "sha256": "r1lH+CR+nVRCPkVo0XwLi35/ven/FEkNhWUTA6cUVxc="
     },
     "fbneo": {
         "owner": "libretro",
         "repo": "fbneo",
-        "rev": "384d3837faa3e66d0641d60e9760c477ffb94495",
-        "sha256": "AABcE/0pqeHmc1CamvEC4ycekJbVqu8DAfCzIQpF/as="
+        "rev": "5ad211ca3d0cfc1945fee6dc260885f2ee661d79",
+        "sha256": "SHURJYmSR42uQyyqYGd071fRci9DZJ6KaD0ZWi3y/S4="
     },
     "fceumm": {
         "owner": "libretro",
         "repo": "libretro-fceumm",
-        "rev": "f52037ad7a558d1e8765d448a34d85569e4ca822",
-        "sha256": "U6iubdMntJ9T+Cw8lP4CPJDjhDYfxzMgWnxrACgPjAw="
+        "rev": "013c6f3b563261747dac316c2ece81a27f963c21",
+        "sha256": "OCtiMkiWvWZYyv+E5KSf06fIrcO9+ZjsUGOVVFWc/c8="
     },
     "flycast": {
         "owner": "libretro",
@@ -182,26 +182,26 @@
     "freeintv": {
         "owner": "libretro",
         "repo": "freeintv",
-        "rev": "22152376f891de3dc1a26b9635fd8318980d6385",
-        "sha256": "jG6/eO2BO0cHPZc1rVMxgrcfj70SwRbFn5eKdwEpT7k="
+        "rev": "295dd3c9e4b2d4f652f6a6a904afbe90a8187068",
+        "sha256": "tz0X6AfD7IL3Y50vjgSO5r6sDhu++6Gj8Rp7de5OqMk="
     },
     "gambatte": {
         "owner": "libretro",
         "repo": "gambatte-libretro",
-        "rev": "671c82eaa6c4e3e28fefb583586f78d3e7b0005d",
-        "sha256": "2hvkMHme8hyP93tGsdPQXpovPk5Ne9UzcYGUizEDsyc="
+        "rev": "15536214cdce31894d374b2ffa2494543057082b",
+        "sha256": "cTSoK6rezRajnuWPt7WkYn3SWL0sTu7h5X3Ig1KukDA="
     },
     "genesis-plus-gx": {
         "owner": "libretro",
         "repo": "Genesis-Plus-GX",
-        "rev": "ed5c591fb2319f12b1058a6f138766d5fdcdd0d8",
-        "sha256": "qluSLdETg4XCIC2LQvhFCr9L+KvTYiYfaIRUnpJDRik="
+        "rev": "144045b30a18ab4b27c3ae46490274988f302748",
+        "sha256": "ydnyPdkJmM+xhuJqIOxZISFcTN8RFgOLbnRvOBJORek="
     },
     "gpsp": {
         "owner": "libretro",
         "repo": "gpsp",
-        "rev": "e554360dd3ed283696fc607877024a219248b735",
-        "sha256": "ImsqB89XmjF8nvs7j8IZVvFltgZRYvF2L7LTcJG/xCU="
+        "rev": "d4547baf26dd70a18eeb38d231ce3f998004ec30",
+        "sha256": "9XU9TmBpuZeAOzqxuKVQZvdHRgX8fm4HcEfleM3jB7E="
     },
     "gw": {
         "owner": "libretro",
@@ -218,20 +218,20 @@
     "hatari": {
         "owner": "libretro",
         "repo": "hatari",
-        "rev": "79d128888ca3efdd27d639a35edf72a9bc81a798",
-        "sha256": "du2xORgAXTSQArqNuFa5gjticgZ+weqySFHVz2Y2qzI="
+        "rev": "e5e36a5262cfeadc3d1c7b411b7a70719c4f293c",
+        "sha256": "T4I3NVEMBKr5HLs60x48VNRl2TMnhqvaF+LTtYQ7qdU="
     },
     "mame": {
         "owner": "libretro",
         "repo": "mame",
-        "rev": "1f6e6075e9668f55d93c5ef4fa3b032c00c0b305",
-        "sha256": "9mnmnzqlE2ixeNSq8406N9xvUKWKVyRjfZ4atTKRt80="
+        "rev": "bd5f688bee8253f9222b13c4d33b6b8f6e442157",
+        "sha256": "23E/EjFXRxoSEG24AHjKW9H5hSjsPs3K/2uC7VJqXN0="
     },
     "mame2000": {
         "owner": "libretro",
         "repo": "mame2000-libretro",
-        "rev": "098df85e3bc04a74db8c810d51fb72879594dc40",
-        "sha256": "VvmDjgR3kgpfPBjo5wUPvxo4mYmpcdE2tlmRbwoGlQE="
+        "rev": "51079410d52da026e67448c482afeac7bcc876e7",
+        "sha256": "glMsTSu7YofKs0+cg1V6tHq1DWWuGl8vAGOUOSHkxFU="
     },
     "mame2003": {
         "owner": "libretro",
@@ -242,8 +242,8 @@
     "mame2003-plus": {
         "owner": "libretro",
         "repo": "mame2003-plus-libretro",
-        "rev": "6147fc1c8b759eb03110ddc71a21c2dbb3f5a685",
-        "sha256": "JAnOx4KOERdYFPga/jWR3Bx5x284JnVzfuspi9jDUEM="
+        "rev": "8f1498fff4f66323abc42b5e628f8760afe077ed",
+        "sha256": "a8EWUcp0fbOYryJ9lJFPK9rIOdcCyb1St71xVMuQBUY="
     },
     "mame2010": {
         "owner": "libretro",
@@ -272,14 +272,14 @@
     "mesen": {
         "owner": "libretro",
         "repo": "mesen",
-        "rev": "7376e98b8b3a6ef4c9e5c8dd34b65554d322019c",
-        "sha256": "9l8fek3Npm8adBQjkMFAnZs6IeLNjeeprbuXEcfRiHw="
+        "rev": "7dc6b816abca8663edc525a11c6115c394462c9c",
+        "sha256": "GPBMipEHDiqwH4KhuGl+Mzcy2IBcPbdmgH69etjXOk4="
     },
     "mesen-s": {
         "owner": "libretro",
         "repo": "mesen-s",
-        "rev": "42eb0e8ad346608dae86feb8a04833d16ad21541",
-        "sha256": "q6zeoNiZtFy8ZYls9/E+O7o9BYTcVcmYjbJA48qiraU="
+        "rev": "6e010d1676d9dd6c6bc2f3ddf6b301bb4c235a99",
+        "sha256": "z+O9wkqUPIjzE4fcHit5yUjoi5WFNUrgB0TS+nWy55o="
     },
     "meteor": {
         "owner": "libretro",
@@ -302,14 +302,14 @@
     "neocd": {
         "owner": "libretro",
         "repo": "neocd_libretro",
-        "rev": "3aa984f8d951ed43240a97233879b7063ea808e8",
-        "sha256": "+k0pOOZR8lbBEEQoqC5+TEG6HKNAK+DMTiOb9fwIBDw="
+        "rev": "327aeceecdf71c8a0c0af3d6dc53686c94fe44ad",
+        "sha256": "cY0P+0EQ0b9df+YT2EMvrxjp5L+DwIg31rEJqchU+hc="
     },
     "nestopia": {
         "owner": "libretro",
         "repo": "nestopia",
-        "rev": "a05e5bce06177c73de6bd233973ed718566e3f9a",
-        "sha256": "U7BkEZl8G/jtqvwCSRIWoqOz3ZyiGAOz65hfLoCoDeM="
+        "rev": "7dbd5c6384c4c6326004c97fd8e6fa07cb4edcef",
+        "sha256": "OBkWP36BzwsEW+ORF2opHlXwXHgGN0l2ZxBuyDO/sKY="
     },
     "np2kai": {
         "owner": "AZO234",
@@ -321,8 +321,8 @@
     "o2em": {
         "owner": "libretro",
         "repo": "libretro-o2em",
-        "rev": "f1050243e0d5285e7769e94a882b0cf39d2b7370",
-        "sha256": "wD+iJ8cKC8jYFZ6OVvX71uO7sSh5b/LLoc5+g7f3Yyg="
+        "rev": "efd749cec2dd1ce42a8aa3048a89f817d271d804",
+        "sha256": "aw0bJyQzYFOlQQOfNsRgqdeUJP1qF4llJxLq5t9oc5g="
     },
     "opera": {
         "owner": "libretro",
@@ -339,41 +339,41 @@
     "pcsx2": {
         "owner": "libretro",
         "repo": "pcsx2",
-        "rev": "7874ca39eb3fe11b3b967dc97e0d08f1bc945d22",
-        "sha256": "CCzIksku5RYXBiQUE2f3fkenvuDHAlwkVLjXd4dem+4="
+        "rev": "0251730a21d7238856d79aa25e2942b48edb38f6",
+        "sha256": "a/lWLBCww4QwxdO7Sbvmfq0XF9FnP4xzF51ljsWk46I="
     },
     "pcsx_rearmed": {
         "owner": "libretro",
         "repo": "pcsx_rearmed",
-        "rev": "40b19b536c6af2474d679d7ec1a529fcbe17a87c",
-        "sha256": "njOSlrXAPu4LlKKgJ4nBq9VCLnxTexU3SO7cBKtG4oA="
+        "rev": "861f92d714211167fb72583f921c992ada90f0fa",
+        "sha256": "474ZGrRBzu4mtr0QFTQIZp/b5fr0PjY4XERzBMpytTk="
     },
     "picodrive": {
         "owner": "libretro",
         "repo": "picodrive",
-        "rev": "6a0f515f95ea2080c8ac6b0bd2c194b48d991892",
-        "sha256": "d0n0Qj4/6MdM2Ekt9mlz9wTpVC+xjiQ4RAkmUmDeYyM=",
+        "rev": "788a4f955ae308e87705a71c0448ab53cc9c5416",
+        "sha256": "AT7mK0pTDWBSzw2JnK84Yf/4z5V4BYTcb082Pycy1Vk=",
         "fetchSubmodules": true
     },
     "play": {
         "owner": "jpd002",
         "repo": "Play-",
-        "rev": "26bdfebf5b7458fc05061f35233fe5e11f2a9297",
-        "sha256": "BSttx6nhCc0dyqq5b3WLewz8A8PgF2Xu4RM1YQEm4lI=",
+        "rev": "eb061f6be52e68ede8f8094372eda66f9b7b925f",
+        "sha256": "t6o/8xiRqG+1g8BQed0geDzlLTtFiGXg1ZuTuIanXak=",
         "fetchSubmodules": true
     },
     "ppsspp": {
         "owner": "hrydgard",
         "repo": "ppsspp",
-        "rev": "2abe3d615293bdee0cc32d6dd7719bc238e8c107",
-        "sha256": "uO6GVBIIPC0yFw0jjYFOu5y4SQ2zmw8LuKIhHebwvcs=",
+        "rev": "477b1773c2b43d1aeed8bf9c4e0b125326ae7b5a",
+        "sha256": "Xn/6sqV7iswUhHDaLLeugy2b7FtsqanlyY6UsTrKDFM=",
         "fetchSubmodules": true
     },
     "prboom": {
         "owner": "libretro",
         "repo": "libretro-prboom",
-        "rev": "4191903047650b40476f7f7584f4e2248789e4b7",
-        "sha256": "lQtIXsT7K9sPoeDobFFCKA0bj1WGmPezpcEfQCp6QEU="
+        "rev": "b22a6b19fd976a14374db9083baea9c91b079106",
+        "sha256": "NmEWRTHaZjV2Y6Wrc3WOamXCnOawKc2ja1KBDxokRiY="
     },
     "prosystem": {
         "owner": "libretro",
@@ -402,38 +402,38 @@
     "smsplus-gx": {
         "owner": "libretro",
         "repo": "smsplus-gx",
-        "rev": "ed5ec9e540934f8afb08b1c0aced226f8f797885",
-        "sha256": "GgrNBFjIdAg+IV/YNxB/CgvOxUo/J20j0rWfhP7fxak="
+        "rev": "8e8378896bc15c8a9f756339b596171ba266cc14",
+        "sha256": "zvG2SF4zx3Yaaf54NZ2DgsGPN59msW8TvQFCS4OMcHQ="
     },
     "snes9x": {
         "owner": "snes9xgit",
         "repo": "snes9x",
-        "rev": "0a94eaa6dc578a8d099f17af09cca9ce03de0877",
-        "sha256": "al8pKJxgOoL873Yfy9ony63x02ritTVUUp5C2qU67v0="
+        "rev": "78d006ffdbb5cb6944177db52c3640152948d928",
+        "sha256": "Qh+nLtwdLfjwYxXCv49pPPf0mqdxKRv/JLRm82knJu0="
     },
     "snes9x2002": {
         "owner": "libretro",
         "repo": "snes9x2002",
-        "rev": "ef4fa1dddd1c3ed6887d81898ac10c9e210ae84b",
-        "sha256": "gcVM1ip7PvOuEr/2kKWQ+ky1ErkJmENqteyysPX/P0I="
+        "rev": "25d9d4fea4c7d7fcc8608c65c2bec9bcbc41f26e",
+        "sha256": "EYcaWckvTfi2ajx6C1olE5pW51diLSjMdqZdyH8U2Ck="
     },
     "snes9x2005": {
         "owner": "libretro",
         "repo": "snes9x2005",
-        "rev": "abd072aa370620112a88cc7b350c2dfb1b58185a",
-        "sha256": "14XDe0D84xpI53o/HqxlhWUW0MW7sD5dGRZjXXtE2Ac="
+        "rev": "23f759bc4bf2e39733296f7749e446418e3cd0f3",
+        "sha256": "/bZrMp7NHgdYvA3Tw1ZoWXRg7VxmatRUX5cCJsU3NCY="
     },
     "snes9x2010": {
         "owner": "libretro",
         "repo": "snes9x2010",
-        "rev": "f422fcf58320e8cce5aad2abd227f2461251222a",
-        "sha256": "93/TT8tHsDntUoW4qCSAFlinUYUZasHb1vCGGkq+oJM="
+        "rev": "b12f3ba46f09dd5d0254676ed4b9e289d16b9ea8",
+        "sha256": "i4GEqZkgwlehuUQGcjLdMkO9xNWRs8k+3y2OGivwXCw="
     },
     "stella": {
         "owner": "stella-emu",
         "repo": "stella",
-        "rev": "279cffe7b74909ec936bb44a4c70e98d50cc8420",
-        "sha256": "jmtNEDZmw90eCfGBaAuxYz5zjgjQ0QYPdYWKXPIDOL0="
+        "rev": "fc1d87f6def11cec8773e89009ae8ed152d12487",
+        "sha256": "sja3OuTYq0BZwzuNFQ/pX6fCLaDWEbzTqlcQTxV87ZM="
     },
     "stella2014": {
         "owner": "libretro",
@@ -444,8 +444,8 @@
     "swanstation": {
         "owner": "libretro",
         "repo": "swanstation",
-        "rev": "74b958ceae11a1b72ba17d5b783b5eb1a6166701",
-        "sha256": "ge2jhOQmBs+MmWCcdfrn3gshS7ABAnLo5iyKi37wbRY="
+        "rev": "359086eed01e63816ad9daf826dc719da7b6e96a",
+        "sha256": "y4qQecbimsBShROeM9GzlGlKcr5TV5FxOb5pzmQf4LE="
     },
     "tgbdual": {
         "owner": "libretro",
@@ -462,8 +462,8 @@
     "tic80": {
         "owner": "libretro",
         "repo": "tic-80",
-        "rev": "510fcacef43b662b9fc4586528482048eaeb7fb4",
-        "sha256": "BYwrdeaUHoX60alH2i1CgyWsHE5qopUTB1pw1n6FN+w=",
+        "rev": "e9f62f85a154796c6baaee8a9f6fd0cfdd447019",
+        "sha256": "JTAoIqxqpaLjsQiIpJ4wQsREI5/rTxVxDywoL3oLI4Q=",
         "fetchSubmodules": true
     },
     "vba-m": {
@@ -475,14 +475,14 @@
     "vba-next": {
         "owner": "libretro",
         "repo": "vba-next",
-        "rev": "b218f48bb27b5d3885fa4076ff325922b5acd817",
-        "sha256": "idqGMbMA9mZlIh0QAba3BxpPDi/bFJJkUbnxV3xMOCo="
+        "rev": "ebd175d57ebb2065726099d32034cb25934787ce",
+        "sha256": "hTUlhLzvsemNz6wSmlnQNoNtzaVhipA+hmVmhzZVN+w="
     },
     "vecx": {
         "owner": "libretro",
         "repo": "libretro-vecx",
-        "rev": "28d6efc8972313903d0802a736ff8c3bc115e78f",
-        "sha256": "VYa8s+HB8IYF+HS6SA+sO5DzpgCtnMGrh88KTVNGICY="
+        "rev": "141af284202c86ed0d4ce9030c76954a144287cf",
+        "sha256": "p5vMuG2vr3BTJOQWNcTPb89MlkVrRvJNTIJSU8r9zfU="
     },
     "virtualjaguar": {
         "owner": "libretro",
