From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 27 Jun 2022 18:33:46 +0000
Message-ID: <176557.rc907683267@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc901223670@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc901223670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r907683267
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/name.nix b/nixos/lib/testing/name.nix
> @@ -0,0 +1,7 @@
> +{ lib, ... }:
> +{
> +  options.name = lib.mkOption {
> +    description = "The name of the test.";

New doc:

> The name of the test.
>
> This is used in the derivation names of the [`driver`](#opt-driver) and [`test`](#opt-test) runner.

Seems like I've kept the period. Might make sense, depending on whether it's more of a sentence or more of a title. I think it's neither :shrug:.
I'll happily change it either way if it's the only thing this merge will depend on. I think we ought to fry bigger fish though.
