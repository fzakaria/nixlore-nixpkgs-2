From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] haskellPackages.sydtest: Unbreak by disabling test suite.
Date: Mon, 05 Jun 2023 13:34:50 +0000
Message-ID: <236079.rc1218086216@nixpkgs.nixlore.dev>
In-Reply-To: <236079.patch.333d39c9212e@nixpkgs.nixlore.dev>
References: <236079@nixpkgs.nixlore.dev> <236079.patch.333d39c9212e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236079#discussion_r1218086216
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -283228,7 +283228,6 @@ self: {
>         description = "A modern testing framework for Haskell with good defaults and advanced testing features";
>         license = "unknown";
>         hydraPlatforms = lib.platforms.none;

You'll also need to remove this line as well, otherwise Hydra won't build the package.

```suggestion
```
