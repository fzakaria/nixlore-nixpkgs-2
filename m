From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: fix build on aarch64-darwin
Date: Thu, 03 Nov 2022 10:03:29 +0000
Message-ID: <199258.rc1012700920@nixpkgs.nixlore.dev>
In-Reply-To: <199258.patch.4b107d3fe910@nixpkgs.nixlore.dev>
References: <199258@nixpkgs.nixlore.dev> <199258.patch.4b107d3fe910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199258#discussion_r1012700920
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2164,7 +2164,6 @@ with pkgs;
>  
>    asymptote = callPackage ../tools/graphics/asymptote {
>      texLive = texlive.combine { inherit (texlive) scheme-small epsf cm-super texinfo media9 ocgx2; };
> -    gsl = gsl_1;

Why was this here and why isn't it required anymore? Would be good to have that info in the commit message.
