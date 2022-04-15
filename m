From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.21-13388-4a86638ce -> 0.0.21-13393-3002e592c
Date: Fri, 15 Apr 2022 09:35:55 +0000
Message-ID: <167050.c1099998535@nixpkgs.nixlore.dev>
In-Reply-To: <167050@nixpkgs.nixlore.dev>
References: <167050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167050#issuecomment-1099998535
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably should skip this update - it runs, but fails to boot any games. Also the UI looks a bit... odd.

```
$ /nix/store/q2jcbhxrdqf8qxbhh1d5kvfwjdanxisp-rpcs3-0.0.21-13393-3002e592c/bin/rpcs3
Debugger: 0
Failed to set RLIMIT_MEMLOCK size to 2 GiB. Try to update your system configuration.
[ALSOFT] (EE) Failed to set real-time priority for thread: Operation not permitted (1)
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
RPCS3: RSX: Could not find a vulkan compatible GPU driver. Your GPU(s) may not support Vulkan, or you need to install the vulkan runtime and drivers
RPCS3: RSX [0x0000000]: SIG: Thread terminated due to fatal error: No vulkan device was created
(in file /build/source/rpcs3/Emu/RSX/VK/VKGSRender.cpp:1202, in function on_init_thread)
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
```
