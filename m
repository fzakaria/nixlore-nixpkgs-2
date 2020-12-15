From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: add option for OptiX
Date: Tue, 15 Dec 2020 19:05:43 +0000
Message-ID: <106888.c745501464@nixpkgs.nixlore.dev>
In-Reply-To: <106888@nixpkgs.nixlore.dev>
References: <106888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106888#issuecomment-745501464
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last thing: I mentioned this earlier, but would it be worth it to ensure that Blender cannot be built with `optixSupport = true` when `cudaSupport = false`? I'm not familiar enough with nixpkgs to know the "correct" way of handling conflicting options, if any.

I _think_ the build will still succeed in this situation (although I'm not able to check right now), OptiX just won't work obviously.
