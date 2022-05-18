From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 18 May 2022 14:28:43 +0000
Message-ID: <162484.rc875971021@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r875971021
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keter.nix b/nixos/tests/keter.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nodes.machine = { config, pkgs, ... }: {
> +    services.keter = {
> +      enable = true;
> +      keterPackage = pkgs.haskellPackages.keter;
> +        bundle = {
> +            domain = "example.com";
> +            package = pkgs.writeShellScriptBin "run" ''
> +              #! /bin/sh

```suggestion
```
