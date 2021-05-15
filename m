From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovide: init at ba42855
Date: Sat, 15 May 2021 10:25:30 +0000
Message-ID: <122998.c841636073@nixpkgs.nixlore.dev>
In-Reply-To: <122998@nixpkgs.nixlore.dev>
References: <122998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122998#issuecomment-841636073
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am happy to merge this even if neovide doesn't work on my machine (I know it's a fiddly software). I wonder if it wouldn't be more readable to have the skia part in its own file ?
Fails on my system with integrated chipset
```
➜ vulkaninfo | grep GPU                                                                                                                                                                       ~
WARNING: lavapipe is not a conformant vulkan implementation, testing use only.
		GPU id = 0 (llvmpipe (LLVM 11.1.0, 256 bits))
		GPU id = 1 (Intel(R) UHD Graphics 630 (CFL GT2))
		GPU id = 0 (llvmpipe (LLVM 11.1.0, 256 bits))
		GPU id = 1 (Intel(R) UHD Graphics 630 (CFL GT2))
		GPU id = 0 (llvmpipe (LLVM 11.1.0, 256 bits))
		GPU id = 1 (Intel(R) UHD Graphics 630 (CFL GT2))
		GPU id = 0 (llvmpipe (LLVM 11.1.0, 256 bits))
		GPU id = 1 (Intel(R) UHD Graphics 630 (CFL GT2))
GPU id : 0 (llvmpipe (LLVM 11.1.0, 256 bits)):
GPU id : 1 (Intel(R) UHD Graphics 630 (CFL GT2)):
WARNING: lavapipe is not a conformant vulkan implementation, testing use only.
GPU0:
GPU1:
	deviceType     = PHYSICAL_DEVICE_TYPE_INTEGRATED_GPU
```
I think next versions will work on opengl and may be more tolerant. I can test this with a discrete GPU next week.
