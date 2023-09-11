From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: switch to cmake build
Date: Mon, 11 Sep 2023 08:51:46 +0000
Message-ID: <254028.c1713453481@nixpkgs.nixlore.dev>
In-Reply-To: <254028@nixpkgs.nixlore.dev>
References: <254028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254028#issuecomment-1713453481
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what were the downstream failures you saw? I'll see if I can get those working.

Most packages fail with this:

```
CMake Error in opencv_contrib/hdf/CMakeLists.txt:
  Imported target "hdf5-shared" includes non-existent path

    "/nix/store/m17gmgz93igbyi1igyn2475n36c7vzj6-hdf5-1.14.2/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```
