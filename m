From: "asininemonkey" <asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: using a newer mesa version for drivers crashes DEs under wayland
Date: Mon, 03 Apr 2023 17:26:33 +0000
Message-ID: <223729.c1494706925@nixpkgs.nixlore.dev>
In-Reply-To: <223729@nixpkgs.nixlore.dev>
References: <223729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223729#issuecomment-1494706925
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth you can simulate this breakage in a Parallels VM on macOS. I'm running unstable with mesa_22 in both my VM and my AMD 5900X CPU 6800XT GPU based home system:

Kernel: 6.2.8
GNOME: 43.3
Wayland: 1.21.0

Parallels Driver Details:
```
VkPhysicalDeviceDriverProperties:
---------------------------------
	driverID        = DRIVER_ID_MESA_LLVMPIPE
	driverName      = llvmpipe
	driverInfo      = Mesa 22.3.7 (LLVM 15.0.7)
	conformanceVersion:
		major    = 1
		minor    = 3
		subminor = 1
		patch    = 1
```
