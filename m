From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11_beta: 530.41.03 -> 535.43.02
Date: Mon, 05 Jun 2023 17:44:29 +0000
Message-ID: <235036.c1577213414@nixpkgs.nixlore.dev>
In-Reply-To: <235036@nixpkgs.nixlore.dev>
References: <235036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235036#issuecomment-1577213414
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it, turning on `Rendering -> Render -> Denoise` and selecting `OptiX` triggers the load, and it looks like it can be position-independent:

> [pid 23688] openat(AT_FDCWD, "/run/opengl-driver/lib/nvoptix.bin", O_RDONLY) = -1 ENOENT (No such file or directory)
> [pid 23688] openat(AT_FDCWD, "/usr/share/nvidia/nvoptix.bin", O_RDONLY) = -1 ENOENT (No such file or directory)
