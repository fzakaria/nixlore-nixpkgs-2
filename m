From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpm: download from GitHub releases instead of GitHub source code
Date: Sat, 23 Jul 2022 09:33:31 +0000
Message-ID: <181731.c1193095276@nixpkgs.nixlore.dev>
In-Reply-To: <181731@nixpkgs.nixlore.dev>
References: <181731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181731#issuecomment-1193095276
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works:

```
$ diff -u ~/.nix-profile/share/cpm/CPM.cmake results/cpm/share/cpm/CPM.cmake
--- /Users/smancill/.nix-profile/share/cpm/CPM.cmake	1969-12-31 21:00:01.000000000 -0300
+++ results/cpm/share/cpm/CPM.cmake	1969-12-31 21:00:01.000000000 -0300
@@ -28,7 +28,7 @@

 cmake_minimum_required(VERSION 3.14 FATAL_ERROR)

-set(CURRENT_CPM_VERSION 1.0.0-development-version)
+set(CURRENT_CPM_VERSION 0.35.1)

 if(CPM_DIRECTORY)
   if(NOT CPM_DIRECTORY STREQUAL CMAKE_CURRENT_LIST_DIR)
```
