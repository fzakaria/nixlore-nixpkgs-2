From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Mon, 20 Feb 2023 07:09:00 +0000
Message-ID: <207552.c1436457042@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1436457042
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to report that other than the kernel console and USB-C port oddities, I have had no issues running my 7900 XTX on NixOS now that LLVM15 and the updated Mesa builds are in Nixpkgs. Though I am running Wayland with Sway, so not sure about Xorg.

OpenGL and Vulkan programs both work perfectly, and Blender properly detects it as a HIP device (using `blender-hip` package). The only problems I'm having appear to be issues upstream (both in `mesa` and `amdvlk`). Steam games (both native and Proton) seem to work fine as well.

Just wanted to add my 2-cents in case people are still waiting for further reports to close this ticket.
