From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: black screen after resume from suspend
Date: Fri, 31 Mar 2023 23:37:05 +0000
Message-ID: <223690.c1492722510@nixpkgs.nixlore.dev>
In-Reply-To: <223690@nixpkgs.nixlore.dev>
References: <223690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223690#issuecomment-1492722510
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>that's a known issue. You have too little free RAM to suspend as suspending means evacuating all VRAM into system memory

i have 32 GB RAM, 32 GB SWAP and 8 GB VRAM. i see how that can be an issue in this context when RAM and VRAM are filled

i had reported a similar issue before and there where multiple fixes

https://gitlab.freedesktop.org/drm/amd/-/issues/2223
https://github.com/torvalds/linux/commit/8d4de331f1b24a22d18e3c6116aa25228cf54854 (in 6.1)
https://github.com/systemd/systemd/issues/25151 is still open
