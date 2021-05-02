From: "Mazurel" <Mazurel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogre: Added SDL2 as a dependency
Date: Sun, 02 May 2021 10:56:56 +0000
Message-ID: <121487.c830790045@nixpkgs.nixlore.dev>
In-Reply-To: <121487@nixpkgs.nixlore.dev>
References: <121487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121487#issuecomment-830790045
X-GitHub-Login: Mazurel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 121487` at [8309374](https://github.com/NixOS/nixpkgs/commit/8309374a78fd201cb4c352f5c2cd087d400df6a5) run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 2 packages failed to build:
> 
>     * [ogre](https://gist.github.com/0e46e2f36686eca89f91e0ec99f59668)
> 
>     * [ogrepaged](https://gist.github.com/01c8742465b1cdc210e2bc13d67bd9f5)
> 

It seems as if ogre is missing some linux headers on aarch64. Did ogre build for you before this commit ? 

It may be related to the `DOGRE_BUILD_DEPENDENCIES=OFF` flag, although I don't really have a way to check and I don't know if it would make sense.
