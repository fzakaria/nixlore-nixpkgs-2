From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Blender OpenCL GPU acceleration?
Date: Sat, 04 Jul 2020 09:58:21 +0000
Message-ID: <92219.c653746421@nixpkgs.nixlore.dev>
In-Reply-To: <92219@nixpkgs.nixlore.dev>
References: <92219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92219#issuecomment-653746421
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @acowley has packaged the ROCm stack

Thanks for pointing that out. This packaging works for me. Blender system settings then offers blender "Navi 10" under "Cycles Render Devices -> OpenCL."

Can also be that I've already been experiencing GPU-accelerated Blender via the Eevee renderer using OpenGL and that OpenCL is only needed for the Cycles rendering backend. I should do some research on this! Meanwhile thanks again I'm glad to have all drivers working (albeit with seemingly many segfault crashes in the first minutes playing with OpenCL/Cycles and the overlay...)
