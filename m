From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-script: remove phases
Date: Tue, 20 Jul 2021 10:45:42 +0000
Message-ID: <130742.rc673011858@nixpkgs.nixlore.dev>
In-Reply-To: <130742.patch.434306c1610b@nixpkgs.nixlore.dev>
References: <130742@nixpkgs.nixlore.dev> <130742.patch.434306c1610b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130742#discussion_r673011858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-script/default.nix b/pkgs/tools/nix/nix-script/default.nix
> @@ -15,13 +15,21 @@ stdenv.mkDerivation {
>      (haskellPackages.ghcWithPackages (hs: with hs; [ posix-escape ]))
>    ];
>  
> -  phases = [ "buildPhase" "installPhase" "fixupPhase" ];
> +  #phases = [ "buildPhase" "installPhase" "fixupPhase" ];

```suggestion
```
