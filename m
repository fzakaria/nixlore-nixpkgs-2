From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Thu, 22 Feb 2024 16:54:28 +0000
Message-ID: <232458.c1959863827@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-1959863827
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks.
> 
> Broken on [44dbbce](https://github.com/NixOS/nixpkgs/commit/44dbbcea48ff4fd6337a8376519ebc4219927229) (master) and [6458f9f](https://github.com/NixOS/nixpkgs/commit/6458f9f1f4f3c7706d3f2ff15ea475df17227d8a) (from #271923 that closed this issue).
> 
> Same goes for [8ddc8e3](https://github.com/NixOS/nixpkgs/commit/8ddc8e335530af3d1394fe323838ade3b0a7d2f6).



> This looks like a different issue to the one I fixed in #271923 . If I have some time in the next few days I'll try to take a look.

Sorry, it's possible that I created some confusion by discussing 2 distinct issues in this thread:

1. The path issue in the issue description that @tmplt rediscovered. As far as I know, this has not been fixed, so it seems like this issue should remain open
2. The crash due to Qt libraries mentioned in a comment (https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-1555095211) and fixed by https://github.com/NixOS/nixpkgs/pull/271923. I think merging that PR improperly closed this issue, since (1) hadn't been addressed

I managed to patch (1) (https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-1556261350), but had not gotten around to opening a PR (if the approach seems reasonable, happy to do this)
