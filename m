From: "leo60228" <leo@60228.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nmigen-boards, nmigen, nmigen-soc: add aliases
Date: Sun, 02 Jan 2022 05:07:22 +0000
Message-ID: <153163.patch.e5fb34c7dffa@nixpkgs.nixlore.dev>
In-Reply-To: <153163@nixpkgs.nixlore.dev>
References: <153163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153163/commits/e5fb34c7dffa60e07dcc3fc869da9193fef076a5
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-aliases.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f131cfcb06ee..accd6e6ed02b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -62,6 +62,9 @@ mapAliases ({
   Keras = keras; # added 2021-11-25
   lammps-cython = throw "lammps-cython no longer builds and is unmaintained"; # added 2021-07-04
   MechanicalSoup = mechanicalsoup; # added 2021-06-01
+  nmigen-boards = throw "nmigen-boards was removed, you may wish to use amaranth-boards"; # added 2022-01-10
+  nmigen = throw "nmigen was removed, you may wish to use amaranth"; # added 2022-01-10
+  nmigen-soc = throw "nmigen-soc was removed, you may wish to use amaranth-soc"; # added 2022-01-10
   pam = python-pam; # added 2020-09-07.
   PasteDeploy = pastedeploy; # added 2021-10-07
   powerlineMemSegment = powerline-mem-segment; # added 2021-10-08
