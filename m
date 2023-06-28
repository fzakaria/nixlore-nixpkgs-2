From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blst: init at 0.3.10
Date: Wed, 28 Jun 2023 08:31:40 +0000
Message-ID: <220486.rc1244877511@nixpkgs.nixlore.dev>
In-Reply-To: <220486.patch.5bbd857794eb@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev> <220486.patch.5bbd857794eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486#discussion_r1244877511
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blst/default.nix b/pkgs/development/libraries/blst/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    
> +    ./build.sh
> +
> +    runHook postBuild
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild

    ./build.sh

    runHook postBuild
  '';
```
