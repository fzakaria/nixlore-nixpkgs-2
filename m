From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: init at 0.13.0
Date: Sun, 29 Aug 2021 20:00:49 +0000
Message-ID: <136103.c907861690@nixpkgs.nixlore.dev>
In-Reply-To: <136103@nixpkgs.nixlore.dev>
References: <136103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136103#issuecomment-907861690
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are some complicating factors which make build2 a nontrivial addition to nixpkgs:
> 
>     * it is built using itself, so needs a separate bootstrapping step
> 
>     * it is used to build other packages, so needs manual setup-hook wiring to be aware of buildInputs in the nix store (see e.g. cmake's setup hook, https://github.com/NixOS/nixpkgs/blob/6b369a4de7e6b5ed7d4519581de3bc3d7a3cd5be/pkgs/development/tools/build-managers/cmake/setup-hook.sh)
> 
> 
> I have a local wip branch I've been toying with on and off for a couple months which attempts this. There are still some issues, such as extraneous back-references to -dev store paths. I'm happy to open a draft PR if you'd like to play around with it.

I'd rather give it into your hands completely because I don't even understand the problem.
At the end of the day there are three binaries in the result and no trace of the bootstrapping...
