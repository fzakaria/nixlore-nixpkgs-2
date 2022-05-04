From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-graphics-compiler is not being fetched from the cache and the compilation fails
Date: Wed, 04 May 2022 21:09:09 +0000
Message-ID: <169729.c1117940926@nixpkgs.nixlore.dev>
In-Reply-To: <169729@nixpkgs.nixlore.dev>
References: <169729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169729#issuecomment-1117940926
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rowanG077, beautiful :)

Did you also find the switch `buildWithPatches` in `opencl-clang` and `spirv-llvm-translator` being unnecessary?

Also i noticed some of the existing `cmakeFlags` do not apply any longer and need to be cleaned up.

The `lit` llvm testing tool needs some more work though, got it to work for the static `libLLVMSPIRVLib.a` version of `spirv-llvm-translator` but not for the dynamic one.
