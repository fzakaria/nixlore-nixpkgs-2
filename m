From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 22:51:42 +0000
Message-ID: <225661.c1506067232@nixpkgs.nixlore.dev>
In-Reply-To: <225661@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#issuecomment-1506067232
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no problem!

> I think we're going to merge this PR just with the ad hoc hacks for jaxlib (modulo `cudatoolkit/extension.nix` confusion) because we want the CI to start building cache again.

sounds good!

I suspect tweaking `cc-wrapper` for this use case will quickly get entangled in "compiler builtins lib source vs C++ stdlib source" / other `cc-wrapper` clean up efforts; makes sense not to block any of this work on that. 🙂
