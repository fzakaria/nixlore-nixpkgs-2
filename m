From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 05 Jul 2021 00:19:19 +0000
Message-ID: <119719.rc663576875@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r663576875
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/seafile.nix b/nixos/tests/seafile.nix
> @@ -0,0 +1,120 @@
> +import ./make-test-python.nix ({ pkgs, ... }:
> +  let
> +    client = { config, pkgs, ... }: {
> +      virtualisation.memorySize = 256;
> +      environment.systemPackages = [ pkgs.seafile-shared ];

small seahub smoke test, part 1

```suggestion
      environment.systemPackages = [ pkgs.seafile-shared curl ];
```
