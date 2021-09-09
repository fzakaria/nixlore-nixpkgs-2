From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] peertube: darwin evaluation quickfix
Date: Thu, 09 Sep 2021 20:08:30 +0000
Message-ID: <137220.patch.966525cdb53f@nixpkgs.nixlore.dev>
In-Reply-To: <137220@nixpkgs.nixlore.dev>
References: <137220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137220/commits/966525cdb53fcfddb638e0d41871ef22a5bf3819
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/peertube/client/yarn.nix | 2 +-
 pkgs/servers/peertube/yarn.nix        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/peertube/client/yarn.nix b/pkgs/servers/peertube/client/yarn.nix
index 87b9fd7e91ea..68c728e28034 100644
--- a/pkgs/servers/peertube/client/yarn.nix
+++ b/pkgs/servers/peertube/client/yarn.nix
@@ -1,4 +1,4 @@
-{ fetchurl, fetchgit, linkFarm, runCommandNoCC, gnutar }: rec {
+{ fetchurl, fetchgit, linkFarm, gnutar }: rec {
   offline_cache = linkFarm "offline" packages;
   packages = [
     {
diff --git a/pkgs/servers/peertube/yarn.nix b/pkgs/servers/peertube/yarn.nix
index 12ce202925a2..c3cdac638b99 100644
--- a/pkgs/servers/peertube/yarn.nix
+++ b/pkgs/servers/peertube/yarn.nix
@@ -1,4 +1,4 @@
-{ fetchurl, fetchgit, linkFarm, runCommandNoCC, gnutar }: rec {
+{ fetchurl, fetchgit, linkFarm, gnutar }: rec {
   offline_cache = linkFarm "offline" packages;
   packages = [
     {
