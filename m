From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jax: 0.2.28 -> 0.3.0
Date: Mon, 14 Feb 2022 05:19:01 +0000
Message-ID: <159099.c1038655404@nixpkgs.nixlore.dev>
In-Reply-To: <159099@nixpkgs.nixlore.dev>
References: <159099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159099#issuecomment-1038655404
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/159099/commits/f3753388ad7291ee20f9bd07c25b9a66ed62269a we are now building against `protobuf` instead of `protobuf3_12`. An interesting note about that commit: `fetchAttrs` hashes had to be updated for the CPU version, but not for the GPU version for some reason. Either way, both versions build just fine now.

I'll go ahead and squash and merge tomorrow unless anyone objects!
