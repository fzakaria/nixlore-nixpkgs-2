From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.24.3 -> 3.25.1
Date: Wed, 21 Dec 2022 13:12:49 +0000
Message-ID: <206799.rc1054373201@nixpkgs.nixlore.dev>
In-Reply-To: <206799.patch.809f21a32f3f@nixpkgs.nixlore.dev>
References: <206799@nixpkgs.nixlore.dev> <206799.patch.809f21a32f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206799#discussion_r1054373201
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/002-application-services.diff b/pkgs/development/tools/build-managers/cmake/002-application-services.diff
> @@ -1,20 +1,18 @@
> -diff --git a/Source/CMakeLists.txt b/Source/CMakeLists.txt

To reduce the diff, can you clone the CMake repo, checkout the 3.25.1 tag, remove the lines, and then `git diff`? (I'm sorry for being so pedantic here, please yell at me if you think I should just stop.)
