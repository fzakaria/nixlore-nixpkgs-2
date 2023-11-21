From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq-desktop: 1.9.12 -> 1.9.14
Date: Tue, 21 Nov 2023 22:14:49 +0000
Message-ID: <260499.c1821787663@nixpkgs.nixlore.dev>
In-Reply-To: <260499@nixpkgs.nixlore.dev>
References: <260499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260499#issuecomment-1821787663
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can download https://github.com/NixOS/nixpkgs/blob/5aeffc48db71fac1f3e7f379bea09e3353108c22/pkgs/applications/blockchains/bisq-desktop/default.nix
> 
> And then add an entry to flake.nix:
> 
> ```
>   bisq-desktop = callPackage .pkgs/bisq-desktop.nix {
>     openjdk11 = pkgs.openjdk11.override { enableJavaFX = true; };
>   };
> ```

Thank You! I will give it a try
