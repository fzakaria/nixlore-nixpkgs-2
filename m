From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSUserEnvBubblewrap: mount vulkan ICDs
Date: Thu, 25 Nov 2021 16:52:43 +0000
Message-ID: <135024.c979357283@nixpkgs.nixlore.dev>
In-Reply-To: <135024@nixpkgs.nixlore.dev>
References: <135024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135024#issuecomment-979357283
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you running an AMD, NVIDIA, or Intel GPU?

Nvidia legacy 470: https://github.com/bendlas/nixos-config/blob/6f6d1c7e0ab1cf6f242d3be2afd5165b96c98803/nitox.nix#L108

```
$ uname -a
Linux nitox 5.10.80 #1-NixOS SMP Thu Nov 18 13:04:33 UTC 2021 x86_64 GNU/Linux

$ glxinfo
name of display: :0
display: :0  screen: 0
direct rendering: Yes
server glx vendor string: NVIDIA Corporation
server glx version string: 1.4
...
OpenGL vendor string: NVIDIA Corporation
OpenGL renderer string: NVIDIA GeForce GTX 670/PCIe/SSE2
OpenGL core profile version string: 4.6.0 NVIDIA 470.86
OpenGL core profile shading language version string: 4.60 NVIDIA
...
```
