From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update nixos-rebuild man page to reflect target-host change
Date: Wed, 22 Dec 2021 09:00:25 +0000
Message-ID: <151718.patch.d7efe6714be0@nixpkgs.nixlore.dev>
In-Reply-To: <151718@nixpkgs.nixlore.dev>
References: <151718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151718/commits/d7efe6714be02716acb3f85fcf99920693b8f3d8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See:
https://github.com/NixOS/nixpkgs/pull/126614
(cherry picked from commit 558375993e156c3c5034368f32ff9fd5c87f5604)
---
 nixos/doc/manual/man-nixos-rebuild.xml | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
index 0e0ea5d74b0b..6c7fc57f8d83 100644
--- a/nixos/doc/manual/man-nixos-rebuild.xml
+++ b/nixos/doc/manual/man-nixos-rebuild.xml
@@ -535,12 +535,8 @@
      </para>
 
      <para>
-      If <option>--build-host</option> is not explicitly specified,
-      <option>--build-host</option> will implicitly be set to the same value as
-      <option>--target-host</option>. So, if you only specify
-      <option>--target-host</option> both building and activation will take
-      place remotely (and no build artifacts will be copied to the local
-      machine).
+      If <option>--build-host</option> is not explicitly specified, building
+      will take place locally.
      </para>
 
      <para>
