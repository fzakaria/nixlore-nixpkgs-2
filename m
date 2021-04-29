From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pam: fix build
Date: Thu, 29 Apr 2021 07:04:05 +0000
Message-ID: <121049.c828990553@nixpkgs.nixlore.dev>
In-Reply-To: <121049@nixpkgs.nixlore.dev>
References: <121049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121049#issuecomment-828990553
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> On 29. Apr 2021, at 06:01, Niko Pavlinek ***@***.***> wrote:
> 
> ﻿
> It's just pam:
> 
>     extra-libraries: pam
> In cabal2nix, I'm assuming it needs to be added to libNixName in src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs?
> 

Exactly!
