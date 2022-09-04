From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] move-cli: init at unstable-2022-08-28
Date: Sun, 04 Sep 2022 11:21:29 +0000
Message-ID: <188655.rc962296230@nixpkgs.nixlore.dev>
In-Reply-To: <188655.patch.aacd726dc8c4@nixpkgs.nixlore.dev>
References: <188655@nixpkgs.nixlore.dev> <188655.patch.aacd726dc8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188655#discussion_r962296230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24550,6 +24550,11 @@ with pkgs;
>  
>    moq = callPackage ../development/tools/moq { };
>  
> +  wrapWithMoveProverDeps = callPackage ../development/tools/move/wrapWithMoveProverDeps.nix { };

```suggestion
  move-wrapWithMoveProverDeps = callPackage ../development/tools/move/wrapWithMoveProverDeps.nix { };
```
or it would probably be even better to move this to passthru of move-cli.
