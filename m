From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release: add curl tests as a blocker
Date: Mon, 08 Aug 2022 18:52:48 +0000
Message-ID: <185696.patch.954785ac44ee@nixpkgs.nixlore.dev>
In-Reply-To: <185696@nixpkgs.nixlore.dev>
References: <185696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185696/commits/954785ac44ee60dc00b4f85700db3d09b9a7fe93
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index bac3d1b1171d..e1c0bb5f9295 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -98,6 +98,7 @@ let
               jobs.pkgs-lib-tests
               jobs.stdenv.x86_64-linux
               jobs.cargo.x86_64-linux
+              jobs.curl.x86_64-linux.tests.withCheck
               jobs.go.x86_64-linux
               jobs.linux.x86_64-linux
               jobs.pandoc.x86_64-linux
