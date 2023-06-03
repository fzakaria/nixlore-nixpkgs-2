From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11_beta: 530.41.03 -> 535.43.02
Date: Sat, 03 Jun 2023 16:48:03 +0000
Message-ID: <235036.c1575062965@nixpkgs.nixlore.dev>
In-Reply-To: <235036@nixpkgs.nixlore.dev>
References: <235036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235036#issuecomment-1575062965
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay... turns out that is generally configured at a nixpkgs level, not a nixos or home-manager level (like configAllowUnfree).  I've re-configured, and I'm rebuilding my system with cudaSupport = true.  (For my CUDA tests before, I was using torchWithCuda directly).
