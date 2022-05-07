From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb: 4.0, 4.2, 4.4 and 5.0 broken at master
Date: Sat, 07 May 2022 21:00:35 +0000
Message-ID: <171928.c1120289574@nixpkgs.nixlore.dev>
In-Reply-To: <171928@nixpkgs.nixlore.dev>
References: <171928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171928#issuecomment-1120289574
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, master seems to be building just fine on macOS. Started a build, which hasn't completed yet. But I've got past the check phase for `5_0`. Could you check a different revision?:
> 
> ```
> NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:NixOS/nixpkgs/a7cf9372e97725eaa6da1e72698af9d23a3ea083#mongodb-5_0
> ```
> 
> This points to master shortly after the PR was merged.



Yes I can build (or atleast start the build) with 92402c908ff53ee426f112a5fc13928105668f9d (mongodb: 5.0.5 -> 5.0.7).

Also, I had forgotten how heavy it was to compile mongo :P
