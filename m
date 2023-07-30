From: "Netruk44" <Netruk44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Sun, 30 Jul 2023 17:12:07 +0000
Message-ID: <245433.c1657222667@nixpkgs.nixlore.dev>
In-Reply-To: <245433@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#issuecomment-1657222667
X-GitHub-Login: Netruk44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After making the commented change, OpenMW compiled but still failed to link on Darwin:

```
[100%] Linking CXX executable ../../OpenMW.app/Contents/MacOS/openmw
ld: framework not found VideoToolbox
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [apps/openmw/CMakeFiles/openmw.dir/build.make:5419: OpenMW.app/Contents/MacOS/openmw] Error 1
make[1]: *** [CMakeFiles/Makefile2:828: apps/openmw/CMakeFiles/openmw.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
error: boost::bad_format_string: format-string is ill-formed
```

I don't have any more time right now to look into this right now, but I can keep looking into this later.
