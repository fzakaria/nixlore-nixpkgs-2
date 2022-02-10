From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidfuzz: 1.9.1 -> 2.0.2
Date: Thu, 10 Feb 2022 03:53:41 +0000
Message-ID: <158881.c1034466561@nixpkgs.nixlore.dev>
In-Reply-To: <158881@nixpkgs.nixlore.dev>
References: <158881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158881#issuecomment-1034466561
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does someone know what I'm doing wrong?
```
CMake Error at /nix/store/irw4fr32wv87sq0d81ljxz9al30b7shq-python3.9-scikit-build-0.12.0/lib/python3.9/site-packages/skbuild/resources/cmake/targetLinkLibrariesWithDynamicLookup.cmake:579 (target_link_libraries):
  The keyword signature for target_link_libraries has already been used with
  the target "cpp_utils".  All uses of target_link_libraries with a target
  must be either all-keyword or all-plain.

  The uses of the keyword signature are here:

   * src/cython/CMakeLists.txt:8 (target_link_libraries)

Call Stack (most recent call first):
  /nix/store/irw4fr32wv87sq0d81ljxz9al30b7shq-python3.9-scikit-build-0.12.0/lib/python3.9/site-packages/skbuild/resources/cmake/FindPythonExtensions.cmake:427 (target_link_libraries_with_dynamic_lookup)
  src/cython/CMakeLists.txt:9 (python_extension_module)
```
