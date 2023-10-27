From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Fri, 27 Oct 2023 18:21:34 +0000
Message-ID: <235230.rc1374910006@nixpkgs.nixlore.dev>
In-Reply-To: <235230.patch.a364aea0f38a@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev> <235230.patch.a364aea0f38a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#discussion_r1374910006
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -520,7 +520,7 @@ rec {
>          cpu = cpu.name;
>          vendor = vendor.name;
>          kernel = kernelName kernel;
> -        inherit optExecFormat;
> +        #inherit optExecFormat;

Why doesn't this commit remove the line?
