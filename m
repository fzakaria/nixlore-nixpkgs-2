From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-beta: fix darwin build
Date: Thu, 08 Sep 2022 22:45:54 +0000
Message-ID: <190373.c1241310765@nixpkgs.nixlore.dev>
In-Reply-To: <190373@nixpkgs.nixlore.dev>
References: <190373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190373#issuecomment-1241310765
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` on x86_64-darwin errors out for me:

```
-- Checking for module 'minizip-ng>=3.0.0'
--   No package 'minizip-ng' found
-- Shared minizip not found, falling back to the static library
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for inttypes.h
-- Looking for inttypes.h - found
CMake Error at Externals/minizip/CMakeLists.txt:63 (check_function_exists):
  Unknown CMake command "check_function_exists".


-- Configuring incomplete, errors occurred!
```

Full log: [pr190373_dolphin-emu-beta.log](https://github.com/NixOS/nixpkgs/files/9531045/pr190373_dolphin-emu-beta.log)
