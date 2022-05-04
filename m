From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-graphics-compiler is not being fetched from the cache and the compilation fails
Date: Wed, 04 May 2022 21:51:52 +0000
Message-ID: <169729.c1117969634@nixpkgs.nixlore.dev>
In-Reply-To: <169729@nixpkgs.nixlore.dev>
References: <169729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169729#issuecomment-1117969634
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rowanG077 it's a bit offtopic, but i'm curious to know. 
Do you understand and care to explain to me some details of why this segfault happened when the `libLLVMSPIRVLib.a` was present and linked/loaded into the build of `intel-compute-runtime` within the test run or at runtime through `clinfo`?
