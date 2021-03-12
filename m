From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 7zz: init at 21.01
Date: Fri, 12 Mar 2021 15:08:50 +0000
Message-ID: <116054.c797549856@nixpkgs.nixlore.dev>
In-Reply-To: <116054@nixpkgs.nixlore.dev>
References: <116054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116054#issuecomment-797549856
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 116054` at [210b115](https://github.com/NixOS/nixpkgs/commit/210b115a48ce16332df598840c461fce95f2fb03) run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package built successfully:
> 2 suggestions:
> 
>     * warning: [missing-phase-hooks](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md)
>       `buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.
>       Near pkgs/tools/archivers/7zz/default.nix:29:3:
>       ```
>          |
>       29 |   buildPhase = "";
>          |   ^
>       ```
> 
>     * warning: [missing-phase-hooks](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md)
>       `installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.
>       Near pkgs/tools/archivers/7zz/default.nix:31:3:
>       ```
>          |
>       31 |   installPhase = ''
>          |   ^
>       ```

Resolved.
