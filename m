From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vulkan-sdk: 1.3.236.0 -> 1.3.239.0
Date: Mon, 30 Jan 2023 21:28:01 +0000
Message-ID: <213631.c1409366940@nixpkgs.nixlore.dev>
In-Reply-To: <213631@nixpkgs.nixlore.dev>
References: <213631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213631#issuecomment-1409366940
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to bump MoltenVK to 1.2.2, but I’m getting a failure building ~~SPIRV-Tools~~ edit: actually, this is gslang that is failing.

```
ld: unknown option: --no-undefined
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [External/spirv-tools/source/CMakeFiles/SPIRV-Tools-shared.dir/build.make:1207: Extern>
make[1]: *** [CMakeFiles/Makefile2:1251: External/spirv-tools/source/CMakeFiles/SPIRV-Tools-shared.>
make[1]: *** Waiting for unfinished jobs....
```
