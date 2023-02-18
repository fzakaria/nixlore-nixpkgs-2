From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: amdvlk
Date: Sat, 18 Feb 2023 23:38:20 +0000
Message-ID: <216294.c1435792704@nixpkgs.nixlore.dev>
In-Reply-To: <216294@nixpkgs.nixlore.dev>
References: <216294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216294#issuecomment-1435792704
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experience the same problem:

```
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/cb4pmz31hb8jd30l5qh9ny14cfwdg4bj-amdvlk-2022.Q4.4.drv' failed with exit code 1;
       last 10 log lines:
       > [196/2595] Building CXX object compiler/llpc/llvm/lib/Support/CMakeFiles/LLVMSupport.dir/Error.cpp.o
       > [197/2595] Building CXX object compiler/llpc/llvm/lib/Support/CMakeFiles/LLVMSupport.dir/FileOutputBuffer.cpp.o
       > [198/2595] Building CXX object compiler/llpc/llvm/lib/Support/CMakeFiles/LLVMSupport.dir/ELFAttributeParser.cpp.o
       > [199/2595] Building CXX object compiler/llpc/llvm/lib/Support/CMakeFiles/LLVMSupport.dir/FileUtilities.cpp.o
       > [200/2595] Building CXX object compiler/llpc/llvm/lib/Support/CMakeFiles/LLVMSupport.dir/FileCollector.cpp.o
       > [201/2595] Building CXX object compiler/llpc/llvm/lib/Support/CMakeFiles/LLVMSupport.dir/APInt.cpp.o
       > [202/2595] Building CXX object compiler/llpc/llvm/lib/Demangle/CMakeFiles/LLVMDemangle.dir/ItaniumDemangle.cpp.o
       > [203/2595] Building CXX object compiler/llpc/llvm/lib/Support/CMakeFiles/LLVMSupport.dir/APFloat.cpp.o
       > [204/2595] Building CXX object compiler/llpc/llvm/lib/Support/CMakeFiles/LLVMSupport.dir/CommandLine.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/cb4pmz31hb8jd30l5qh9ny14cfwdg4bj-amdvlk-2022.Q4.4.drv'.
error: 1 dependencies of derivation '/nix/store/cjavca5yx86wmkkjljawifh62h82lacq-opengl-drivers-32bit.drv' failed to build
```
