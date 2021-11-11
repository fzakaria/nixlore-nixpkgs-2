From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] dotnet-sdk_3: 3.1.19 -> 3.1.21 + dotnet-sdk_5: 5.0.10 -> 5.0.12
Date: Thu, 11 Nov 2021 22:27:22 +0000
Message-ID: <142468.c966670350@nixpkgs.nixlore.dev>
In-Reply-To: <142468@nixpkgs.nixlore.dev>
References: <142468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142468#issuecomment-966670350
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry it's such a pain to update the dependencies for msbuild. You basically need to unpack, patch and build, but without the local nuget sources, then run create-deps.sh.

Thank you @corngood! I think this is what I ended up doing somehow, but the deps.nix created were identical to the existing deps.nix...  and then re-trying to build msbuild simply succeeded. :shrug: 

> I threw together something quick that should work as an example:
> 
> [corngood@msbuild](https://github.com/corngood/nixpkgs/commit/msbuild-deps)
> 
> ```
> nix-shell -A msbuild --run createDeps
> ```
> 
> should create `./deps.nix`

Thanks, I'll give this a spin...
