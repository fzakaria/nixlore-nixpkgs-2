From: "dryya" <dryya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway does not start with Vulkan renderer on AMD GPU
Date: Wed, 19 Jul 2023 14:25:13 +0000
Message-ID: <229108.c1642188729@nixpkgs.nixlore.dev>
In-Reply-To: <229108@nixpkgs.nixlore.dev>
References: <229108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229108#issuecomment-1642188729
X-GitHub-Login: dryya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is a duplicate of https://github.com/NixOS/nixpkgs/issues/216002 . The issue was wlroots specific and fixed in https://gitlab.freedesktop.org/wlroots/wlroots/-/merge_requests/3850 . Using the wlroots/sway versions from https://github.com/nix-community/nixpkgs-wayland (which are built from latest source), I can run sway with WLR_RENDERER=vulkan with no issues on both nvidia and amdgpu.
