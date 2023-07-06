From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 17:52:21 +0000
Message-ID: <241741.c1624091982@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1624091982
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pseudocode nix example of this
> 
> ```nix
> pkgs.zig_0_9.buildZigPackage rec {
>     pname = "packagename";
>     version = "version";
>     src = fetchFromSomewhere {
>     ...
>     }
> }
> ```

Now it works this way, and `top-level/zig-packages.nix` is removed.
