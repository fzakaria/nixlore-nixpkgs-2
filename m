From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 20 Jun 2022 03:21:36 +0000
Message-ID: <176557.rc901224191@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc901223670@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc901223670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r901224191
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/name.nix b/nixos/lib/testing/name.nix
> @@ -0,0 +1,7 @@
> +{ lib, ... }:
> +{
> +  options.name = lib.mkOption {
> +    description = "The name of the test.";

Though then again, maybe nixpkgs has gotten big enough that the parts I touch have a slightly different style than the parts you touch. Who knows.
