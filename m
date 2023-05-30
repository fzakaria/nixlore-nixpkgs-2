From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: show informative error when targeting unsupported capability
Date: Tue, 30 May 2023 18:00:07 +0000
Message-ID: <234097.c1568848819@nixpkgs.nixlore.dev>
In-Reply-To: <234097@nixpkgs.nixlore.dev>
References: <234097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234097#issuecomment-1568848819
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge @samuela I rewrote the PR -- it's now more invasive, but I think it provides a better experience to the user. Although in the process of rewriting/tidying, I did introduce more changes (mostly sorting and making explicit imports of functions and removing the `rec` keyword where I could).

I'd really appreciate another look over, and any suggestions you can make for how to best deduplicate the code I wrote for both CUDA Toolkit and the CUDA redistributables.
