From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 16 Nov 2023 02:45:32 +0000
Message-ID: <225513.c1813704444@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1813704444
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Be able to construct a Julia environment from a `Project.toml`/`Manifest.toml`, rather than a flat list of packages.
> * Be able to supply [artifact overrides](https://pkgdocs.julialang.org/v1/artifacts/#Overriding-artifact-locations) as part of the Nix expression.
> * `TempestSDR`: this package has an issue with OpenGL display on NixOS. We have a workaround earlier in this thread, but it would be good to get it working without fuss.
> * CUDA: there is probably a similar issue to the OpenGL one above when it comes to leveraging hardware-specific CUDA libraries.

These motivations should be on the next PR. 


> At this point, the way I'm feeling about it is that the PR is good and useful for many use-cases, and it would be good to merge it now.
> 
> The remaining feature requests and issues are completely valid, but solving them all here could hold up this PR for an indeterminate amount of time. Instead I'd love to tackle them all as extensions and follow-up issues. For example, the artifact overrides issue deserves a design discussion of its own. On a personal note, it would be reassuring to see that all this work isn't going to be for nothing :)

Agreed, I have been using this PR for some time now, and it is time to merge it into nixpkgs. Although there may be some other tasks pending, this PR is already sufficiently refined.
