From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Sat, 07 Oct 2023 20:21:26 +0000
Message-ID: <258614.c1751810272@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1751810272
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @misuzu Looks like the patch isn't relevant anymore? Tried updating it but the section of the file which it applied for doesn't exist anymore. I've removed the patch so it should work now.

It doesn't build:
```
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB - Success
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB - Success
-- Performing Test LLVM_HAS_ATOMICS
-- Performing Test LLVM_HAS_ATOMICS - Success
CMake Error at cmake/modules/LLDBStandalone.cmake:141 (message):
  Expected directory for clang-resource-headers not found:
  /nix/store/ni26fhzwkncna6h5rbm301s6yzzarbq7-clang-17.0.2-dev/lib/cmake/clang/../../..//lib/clang/17
Call Stack (most recent call first):
  CMakeLists.txt:34 (include)


-- Configuring incomplete, errors occurred!
```
Full log: [lldb-17.0.2.log](https://github.com/NixOS/nixpkgs/files/12838858/lldb-17.0.2.log)
