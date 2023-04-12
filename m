From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 21:36:24 +0000
Message-ID: <225661.c1505982179@nixpkgs.nixlore.dev>
In-Reply-To: <225661@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#issuecomment-1505982179
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rrbutani thank you so much for your reviews, they were more useful that you might suspect! I think we're going to merge this PR just with the ad hoc hacks for jaxlib (modulo `cudatoolkit/extension.nix` confusion) because we want the CI to start building cache again. We want, however, to rework `cudaPackages.backendStdenv` entirely, and thanks to your suggestions I now have a much clearer picture of how we could see that through. I'll make sure to link the relevant PRs when we get to them!
