From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.taskell: jailbreak and dontCheck
Date: Fri, 02 Apr 2021 15:43:07 +0000
Message-ID: <118331.rc606293940@nixpkgs.nixlore.dev>
In-Reply-To: <118331.patch.2a649d0d598c@nixpkgs.nixlore.dev>
References: <118331@nixpkgs.nixlore.dev> <118331.patch.2a649d0d598c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118331#discussion_r606293940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -817,4 +817,5 @@ self: super: builtins.intersectAttrs super {
>    # Tests access internet
>    prune-juice = dontCheck super.prune-juice;
>  
> +  taskell = dontCheck (doJailbreak super.taskell);

Please add a comment why this is required.
