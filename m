From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonRelaxDepsHook fails to remove dependencies when `pythonRemoveDeps = true;`
Date: Fri, 11 Aug 2023 05:27:11 +0000
Message-ID: <248185.c1674228346@nixpkgs.nixlore.dev>
In-Reply-To: <248185@nixpkgs.nixlore.dev>
References: <248185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248185#issuecomment-1674228346
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why are these names different? Why isn't the wheel named minichain-unstable-2023-08-09-*.whl?
> 
> Probably because the wheel name is based on the package metadata.
> 
> Maybe we should just ignore the version during the matching?

Yes, we should.
