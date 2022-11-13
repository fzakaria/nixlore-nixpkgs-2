From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Sun, 13 Nov 2022 17:27:43 +0000
Message-ID: <201027.c1312781438@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1312781438
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to package https://github.com/adil192/saber using this but get
```
building '/nix/store/v2qb5qjwb542irh3mgbjrls89i1yr6jf-saber-0.3.15-deps-flutter-v3.3.3-x86_64-linux.tar.gz.drv'...
unpacking sources
unpacking source archive /nix/store/xq35asfa8xjwcs3k7yhbwv0vgy1ckj8i-source
source root is source
patching sources
configuring
no configure script, doing nothing
installing
Setting "enable-linux-desktop" value to "true".

You may need to restart any open editors for them to read new settings.
Downloading Material fonts...                                      778ms
Downloading Gradle Wrapper...                                       26ms
Downloading package sky_engine...                                  258ms
Downloading flutter_patched_sdk tools...                           573ms
Downloading flutter_patched_sdk_product tools...                   575ms
Downloading linux-x64 tools...                                      4.5s
Downloading linux-x64/font-subset tools...                         221ms
Running "flutter pub get" in source...                             35.1s
Downloading linux-x64/linux-x64-flutter-gtk tools...             2,732ms
Downloading linux-x64-profile/linux-x64-flutter-gtk tools...      1,528ms
Downloading linux-x64-release/linux-x64-flutter-gtk tools...      1,415ms

💪 Building with sound null safety 💪

Building Linux application...
CMake is required for Linux development.
It is likely available from your distribution (e.g.: apt install cmake), or can be downloaded from https://cmake.org/download/
mv: cannot stat '.packages': No such file or directory
error: builder for '/nix/store/v2qb5qjwb542irh3mgbjrls89i1yr6jf-saber-0.3.15-deps-flutter-v3.3.3-x86_64-linux.tar.gz.drv' failed with exit code 1;
```
