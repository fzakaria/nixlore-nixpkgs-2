From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11_beta: 530.41.03 -> 535.43.02
Date: Sat, 03 Jun 2023 12:11:13 +0000
Message-ID: <235036.c1574903872@nixpkgs.nixlore.dev>
In-Reply-To: <235036@nixpkgs.nixlore.dev>
References: <235036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235036#issuecomment-1574903872
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is custom config needed for blender to get the optix backend?

It looks like optix is enabled together with the cuda features in the `blender` derivation. So if you have blender with `cudaSupport` optix should work as well.

As for actually using optix, that should be setting `Preferences ‣ System ‣ Cycles Render Devices` and then enabling GPU rendering for a scene
