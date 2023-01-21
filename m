From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gaiad package to support cosmos network transactions
Date: Sat, 21 Jan 2023 06:31:16 +0000
Message-ID: <210491.rc1083251866@nixpkgs.nixlore.dev>
In-Reply-To: <210491.patch.fe24c2eaefe4@nixpkgs.nixlore.dev>
References: <210491@nixpkgs.nixlore.dev> <210491.patch.fe24c2eaefe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210491#discussion_r1083251866
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/gaiad/default.nix b/pkgs/applications/blockchains/gaiad/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, buildGoModule, fetchzip, nixosTests }:
> +
> +let
> +  bins = [
> +    "gaiad"
> +  ];
> +
> +in

this appears unused?:
```suggestion
```
