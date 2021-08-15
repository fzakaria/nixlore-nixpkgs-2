From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-clhpp: 2.0.12 -> 2.0.15
Date: Sun, 15 Aug 2021 18:16:15 +0000
Message-ID: <134226.c899091106@nixpkgs.nixlore.dev>
In-Reply-To: <134226@nixpkgs.nixlore.dev>
References: <134226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134226#issuecomment-899091106
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
builder for '/nix/store/9ic61jw2i45cqg2ax17cwl5a0anhbhp1-opencl-info-2014-02-21.drv' failed with exit code 2; last 10 log lines:
        |     CL_API_PREFIX__VERSION_1_2_DEPRECATED
  In file included from opencl-info.cpp:10:
  /nix/store/09kywf13gaxgg0zl1j0zag4clzzhhq1m-opencl-clhpp-2.0.15/include/CL/cl2.hpp:18:151: note: '#pragma message: cl2.hpp has been renamed to opencl.hpp to make it clear that it supports all versions of OpenCL. Please include opencl.hpp directly.'
     18 | #pragma message("cl2.hpp has been renamed to opencl.hpp to make it clear that it supports all versions of OpenCL. Please include opencl.hpp directly.")
        |                                                                                                                                                       ^
  opencl-info.cpp: In function 'int main()':
  opencl-info.cpp:167:22: warning: catching polymorphic type 'class cl::Error' by value [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wcatch-value=-Wcatch-value=8;;]
    167 |     catch (cl::Error err) {
        |                      ^~~
  make: *** [Makefile:12: opencl-info] Error 1
```
