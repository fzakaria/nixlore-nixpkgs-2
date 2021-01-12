From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] copy-modules-closure: do some cleanup
Date: Tue, 12 Jan 2021 09:19:16 +0000
Message-ID: <109094.patch.f463297b57dd@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094/commits/f463297b57dd4ba9b5d02c7d98c4bdf93ca988d0
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/copy-modules-closure/main.rs | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/kernel/copy-modules-closure/main.rs b/pkgs/build-support/kernel/copy-modules-closure/main.rs
index 9ff0dac1f7e5..d6f892b94c38 100644
--- a/pkgs/build-support/kernel/copy-modules-closure/main.rs
+++ b/pkgs/build-support/kernel/copy-modules-closure/main.rs
@@ -1,4 +1,4 @@
-use std::os::unix::ffi::{OsStrExt,OsStringExt};
+use std::os::unix::ffi::OsStringExt;
 use std::ffi::{OsStr,OsString};
 use std::path::{Path,PathBuf};
 
@@ -7,7 +7,6 @@ use std::fs;
 use std::fs::{OpenOptions};
 use std::process::{Command,exit};
 use std::io::Write;
-use std::io::ErrorKind;
 use std::io;
 
 use std::collections::HashSet;
