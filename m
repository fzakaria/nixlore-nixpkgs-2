From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11_{legacy340,legacy470}: add patches for recent kernels
Date: Thu, 21 Sep 2023 20:54:04 +0000
Message-ID: <255749.c1730288516@nixpkgs.nixlore.dev>
In-Reply-To: <255749@nixpkgs.nixlore.dev>
References: <255749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255749#issuecomment-1730288516
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the interplay between `nix-prefetch-url` and fixed-hash derivations made me think the hash was correct, when `fetchpatch` produces a different result.

https://github.com/NixOS/nixpkgs/pull/256555
