From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Sun, 05 Dec 2021 16:50:50 +0000
Message-ID: <148550.c986264036@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-986264036
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for building with wayland enabled by default. Unless that does something "funny", like disable X11 as the build system of Renderdoc does, in which case a separate blender-wayland package would be much appreciated.

As for HIP, even if it worked on the Blender side, it requires ROCm which still doesn't officially advertise support for anything past the Radeon VII, and I have yet to manage to run anything more complex than `clinfo` on it without crashing. Can't wait for Blender to finally get that Vulkan renderer.
